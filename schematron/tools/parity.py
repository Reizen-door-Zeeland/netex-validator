"""Compare the verdict of the NL XSD (the oracle) with the generated Schematron, on files and on mutants of them.

Usage: parity.py files <xml>...            both verdicts per file, with the messages
       parity.py mutate <xml>... [--per N]  mutants of valid files: every mutant the NL XSD rejects must be rejected by the Schematron
"""
from __future__ import annotations

import copy
import random
import sys
from collections import Counter, defaultdict
from pathlib import Path

from lxml import etree

sys.path.insert(0, str(Path(__file__).parent))
from run_sch import Validator  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
import os  # noqa: E402

# the oracle and the Schematron generated from it; override with NL_XSD / NL_SCH to test another version of the profile
XSD = Path(os.environ.get("NL_XSD", ROOT / "reference/xsd-nl/netex-nl-met-constraints.xsd"))
SCH = Path(os.environ.get("NL_SCH", ROOT / "schematron/nl-9.4.0.sch"))
NETEX = "http://www.netex.org.uk/netex"


def xsd_errors(schema: etree.XMLSchema, doc) -> list[str]:
    if schema.validate(doc):
        return []
    return [f"{e.line}: {e.message}" for e in schema.error_log]


def cmd_files(paths: list[str]) -> None:
    schema, sch = etree.XMLSchema(etree.parse(str(XSD))), Validator(SCH)
    for p in paths:
        doc = etree.parse(p)
        xe, se = xsd_errors(schema, doc), sch.run(Path(p))
        print(f"\n== {Path(p).name}: NL XSD {'geldig' if not xe else f'{len(xe)} fouten'} | Schematron {'geldig' if not se else f'{len(se)} meldingen'}")
        for msg, n in Counter(m.split(": ", 1)[1][:170] for m in xe).most_common(8):
            print(f"   xsd {n:4d}x {msg}")
        for (fid, msg), n in Counter((fid, m[:150]) for fid, _, m in se).most_common(8):
            print(f"   sch {n:4d}x [{fid}] {msg}")


def mutants(doc, rng: random.Random, per: int):
    """(description, mutated tree) for one instance of every distinct element path, per mutation operator."""
    root = doc.getroot()
    by_path = defaultdict(list)
    for el in root.iter():
        if isinstance(el.tag, str):
            anc = [etree.QName(a).localname for a in el.iterancestors()][:2]
            by_path[(tuple(reversed(anc)), etree.QName(el).localname)].append(el)
    tree = doc
    for (anc, name), els in by_path.items():
        for el in rng.sample(els, min(per, len(els))):
            path = tree.getelementpath(el)
            where = "/".join(anc + (name,))

            def fresh():
                t = copy.deepcopy(tree)
                return t, (t.getroot() if path == '.' else t.find(path))

            if el.getparent() is not None:
                t, e = fresh(); e.getparent().remove(e)
                yield f"verwijder element {where}", t
                t, e = fresh(); e.addnext(copy.deepcopy(e))
                yield f"dupliceer element {where}", t
                t, e = fresh(); e.tag = f"{{{NETEX}}}Onbekend"
                yield f"hernoem element {where}", t
                if e.getnext() is not None:
                    t, e = fresh(); nxt = e.getnext(); nxt.addnext(e)
                    yield f"wissel volgorde {where}", t
                sib = [s for s in el.getparent().getparent().iter() if isinstance(s.tag, str) and s.tag != el.tag and s.getparent() is not el.getparent()][:1] if el.getparent().getparent() is not None else []
                if sib:
                    t, e = fresh(); alien = etree.SubElement(e.getparent(), sib[0].tag); alien.text = "x"
                    yield f"voeg vreemd element {etree.QName(sib[0]).localname} toe naast {where}", t
            for a in el.attrib:
                if a.startswith("{http://www.w3.org/2001/XMLSchema-instance}"):
                    continue
                t, e = fresh(); del e.attrib[a]
                yield f"verwijder attribuut {where}/@{a}", t
                t, e = fresh(); e.set(a, e.get(a) + " ?x")
                yield f"wijzig attribuut {where}/@{a}", t
            t, e = fresh(); e.set("vreemd", "1")
            yield f"voeg attribuut toe aan {where}", t
            if len(el) == 0:
                t, e = fresh(); e.text = (e.text or "") + " ?x"
                yield f"wijzig waarde {where}", t
                t, e = fresh(); e.text = ""
                yield f"maak leeg {where}", t
                t, e = fresh(); etree.SubElement(e, f"{{{NETEX}}}Name").text = "x"
                yield f"voeg kind toe aan blad {where}", t
            else:
                t, e = fresh(); e.text = "tekst"
                yield f"voeg tekst toe aan {where}", t


def cmd_mutate(paths: list[str], per: int) -> None:
    schema, sch = etree.XMLSchema(etree.parse(str(XSD))), Validator(SCH)
    rng = random.Random(1)
    total = Counter()
    missed = defaultdict(list)
    extra = defaultdict(list)
    crashes = defaultdict(list)
    for p in paths:
        doc = etree.parse(p)
        # the base file need not be valid: a mutant counts as rejected when it gives a message the base file does not give
        strip = lambda errs: Counter(e.split(": ", 1)[1] for e in errs)
        base_x = strip(xsd_errors(schema, doc))
        # A mutant is validated as text and has no file name, so every rule on the file name fires on every mutant.
        # Counting those made each mutant look rejected (found 2026-11-29); they are left out on both sides.
        on_name = lambda fid: fid.startswith("NL.bestandsnaam")
        base_s = Counter((fid, m) for fid, _, m in sch.run(Path(p)) if not on_name(fid))
        for desc, t in mutants(doc, rng, per):
            if os.environ.get('ONLY') and not desc.startswith(os.environ['ONLY']):
                continue
            kind = desc.split(" ")[0] + " " + desc.split(" ")[1]
            text = etree.tostring(t, encoding="unicode")      # validate what is written, not the in-memory tree
            xe = list((strip(xsd_errors(schema, etree.ElementTree(etree.fromstring(text)))) - base_x).elements())
            try:
                se = list((Counter((fid, m) for fid, _, m in sch.run(text=text) if not on_name(fid)) - base_s).elements())
            except Exception as e:      # a rule that cannot cope with this input: the validator itself fails
                crashes[str(e)[:300]].append(desc)
                se = [("CRASH", str(e)[:120])]
            total["mutanten"] += 1
            if xe:
                total["door XSD afgekeurd"] += 1
                if se:
                    total["ook door Schematron afgekeurd"] += 1
                else:
                    missed[kind].append((desc, xe[0][:160]))
            elif se:
                extra[kind].append((desc, se[0][0], se[0][1][:120]))
    print(dict(total))
    print(f"\nREGELS LOPEN VAST (de Schematron-run breekt af): {sum(map(len, crashes.values()))}")
    for msg, items in crashes.items():
        print(f"  {len(items)}x {msg}\n      bijv. {items[0]}")
    print(f"\nGEMIST door Schematron (XSD keurt af, Schematron niet): {sum(map(len, missed.values()))}")
    for kind, items in missed.items():
        print(f"  {kind}: {len(items)}")
        for desc, err in items[:6]:
            print(f"      {desc}  ->  {err}")
    print(f"\nSTRENGER dan de XSD (Schematron keurt af, XSD niet): {sum(map(len, extra.values()))}")
    for kind, items in extra.items():
        print(f"  {kind}: {len(items)}")
        for desc, fid, msg in items[:6]:
            print(f"      {desc}  ->  [{fid}] {msg}")


if __name__ == "__main__":
    args = sys.argv[2:]
    per = 1
    if "--per" in args:
        i = args.index("--per"); per = int(args[i + 1]); del args[i:i + 2]
    cmd_files(args) if sys.argv[1] == "files" else cmd_mutate(args, per)
