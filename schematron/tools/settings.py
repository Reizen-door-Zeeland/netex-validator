"""Settings of the validator: validator.toml in the root of the repository.

Per rule the severity (fout, waarschuwing, informatie, uit), the message and the fix text; plus a few settings of the web
page. The rules themselves keep their defaults in the Schematron files; the settings file only holds what differs.

  .venv/bin/python schematron/tools/settings.py              checks the settings file and shows what it changes
  .venv/bin/python schematron/tools/settings.py --csv        every rule with its severity and texts, as CSV
  .venv/bin/python schematron/tools/settings.py --markdown   the same as a readable document (docs/regels.md)
Add --config <file.toml> to lay a second settings file over validator.toml.
"""
from __future__ import annotations

import csv
import fnmatch
import sys
import tomllib
from collections import OrderedDict
from pathlib import Path

from lxml import etree

SCH = Path(__file__).resolve().parents[1]
ROOT = SCH.parent
DEFAULT = ROOT / "validator.toml"
SCH_NS = "{http://purl.oclc.org/dsdl/schematron}"
SEVERITY = {"fout": "error", "waarschuwing": "warning", "informatie": "info", "uit": None}
LABEL = {"error": "fout", "warning": "waarschuwing", "info": "informatie", None: "uit"}
ROLE = {"WARNING": "warning", "WARN": "warning", "INFO": "info"}       # a rule without a role is an error
FIELDS = ("ernst", "melding", "oplossing")
SERVER = {"adres": "127.0.0.1", "poort": 8766, "max_meldingen_per_regel": 1000, "bewaar_uploads": 5,
          "cen_xsd": "reference/xsd-cen/NeTEx-2.0.0/xsd/NeTEx_publication-NoConstraint.xsd"}
# Checks that are not Schematron rules: made by validator/server.py. CEN.* and BISON.* get their ids while a file is checked.
BUILTIN = [
    {"id": "XML.welgevormd", "sev": "error", "msg": "Het bestand is geen geldige XML: …", "group": "XML"},
    {"id": "PROFIEL.versie", "sev": "error", "msg": "De regels van het NL-profiel zijn niet uitgevoerd: …", "group": "XML"},
    {"id": "CEN.*", "sev": "error", "msg": "(de melding van de CEN XSD)", "group": "CEN XSD"},
    {"id": "BISON.*", "sev": "error", "msg": "(de melding van de regel van BISON)", "group": "BISON"},
]
OUTSIDE = "XSD.buiten-profiel"       # the name of all rules XSD.<element>.kind together, as the page shows them
GEN_CAT = {"structuur": "Structuur", "attributen": "Attributen", "waarden": "Waarden", "sleutels": "Sleutels", "uniek": "Uniciteit",
           "verwijzingen": "Verwijzingen"}


class SettingsError(Exception):
    pass


def _flatten(node: dict, prefix: str, out: dict, source: Path):
    """[regels.NL.quayref.leeg] and [regels."NL.quayref.leeg"] mean the same: nested tables are joined with dots to one rule id."""
    fields = {k: v for k, v in node.items() if not isinstance(v, dict)}
    if fields:
        if not prefix:
            raise SettingsError(f"{source.name}: onder [regels] hoort eerst een regel-id, gevonden: {', '.join(fields)}")
        for k, v in fields.items():
            if k not in FIELDS:
                raise SettingsError(f"{source.name}: regel {prefix}: onbekende instelling '{k}' (kies uit {', '.join(FIELDS)})")
            if not isinstance(v, str):
                raise SettingsError(f"{source.name}: regel {prefix}: {k} moet tekst tussen aanhalingstekens zijn")
        if "ernst" in fields and fields["ernst"] not in SEVERITY:
            raise SettingsError(f"{source.name}: regel {prefix}: ernst '{fields['ernst']}' bestaat niet (kies uit {', '.join(SEVERITY)})")
        out[prefix] = {**out.pop(prefix, {}), **fields}      # popped first: a later file goes to the end, the last one wins
    for k, v in node.items():
        if isinstance(v, dict):
            _flatten(v, f"{prefix}.{k}" if prefix else k, out, source)


class Settings:
    """validator.toml, with the files given in `extra` laid over it."""

    def __init__(self, extra: list | None = None):
        self.files = [DEFAULT] if DEFAULT.exists() else []
        for p in map(Path, extra or []):
            if not p.exists():
                raise SettingsError(f"instellingenbestand {p} bestaat niet")
            self.files.append(p)
        self.server = dict(SERVER)
        self.rules: OrderedDict[str, dict] = OrderedDict()
        for f in self.files:
            try:
                data = tomllib.loads(f.read_text(encoding="utf-8"))
            except tomllib.TOMLDecodeError as e:
                raise SettingsError(f"{f.name} is geen geldige TOML: {e}") from e
            for k, v in data.get("server", {}).items():
                if k not in SERVER:
                    raise SettingsError(f"{f.name}: onbekende instelling '{k}' onder [server] (kies uit {', '.join(SERVER)})")
                if type(v) is not type(SERVER[k]):
                    raise SettingsError(f"{f.name}: [server] {k} moet {'een getal' if isinstance(SERVER[k], int) else 'tekst'} zijn")
                self.server[k] = v
            for k in data:
                if k not in ("server", "regels"):
                    raise SettingsError(f"{f.name}: onbekend onderdeel [{k}] (kies uit [server] en [regels])")
            _flatten(data.get("regels", {}), "", self.rules, f)
        self.patterns = [k for k in self.rules if any(c in k for c in "*?[")]

    def path(self, key: str) -> Path:
        p = Path(self.server[key])
        return p if p.is_absolute() else ROOT / p

    def override(self, rid: str, also: tuple = ()) -> dict:
        """What the settings say about a rule. Per field: the rule id itself wins, then the group names in `also`
        (see names()), then the last pattern that fits."""
        out: dict = {}
        for name in (*also, rid):
            for pat in self.patterns:
                if fnmatch.fnmatchcase(name, pat):
                    out.update(self.rules[pat])
        for name in (*also, rid):
            out.update(self.rules.get(name, {}))
        return out

    def rule(self, rid: str, sev: str, msg: str, fix: str = "", also: tuple = ()) -> tuple[str, str, str] | None:
        """Severity, message and fix text of one message after the settings; None when the rule is switched off."""
        o = self.override(rid, also)
        if "ernst" in o:
            sev = SEVERITY[o["ernst"]]
            if sev is None:
                return None
        if "melding" in o:
            msg = o["melding"].replace("{melding}", msg)
        return sev, msg, o.get("oplossing", fix)

    def unknown(self, known: list[str]) -> list[str]:
        """Rule ids and patterns in the settings that fit no rule: usually a typing error."""
        free = ("CEN.", "BISON.")                  # ids that only exist while a file is checked
        bad = []
        for key in self.rules:
            if key.startswith(free) or any(fnmatch.fnmatchcase(p, key) for p in free):
                continue
            if not (key in set(known) or (key in self.patterns and any(fnmatch.fnmatchcase(k, key) for k in known))):
                bad.append(key)
        return bad


def _text(el) -> str:
    """The text of an assert or diagnostic, with … where the rule fills in a value from the file."""
    parts = [el.text or ""]
    for child in el:
        if isinstance(child.tag, str):
            parts.append("<element>" if child.tag == SCH_NS + "name" else "…")
        parts.append(child.tail or "")
    return " ".join("".join(parts).split())


def names(rid: str, hint: str = "") -> tuple:
    """The group names a rule can also be set by: the kind of a rule from the XSD (its diagnostic, opl.waarde) and
    XSD.buiten-profiel for every XSD.<element>.kind, which the page shows as one group."""
    return tuple(n for n in (hint, OUTSIDE if rid.startswith("XSD.") and rid.endswith(".kind") else "") if n)


def catalog() -> list[dict]:
    """Every rule of the NL profile as it stands in the Schematron files, plus the checks of the server (BUILTIN).
    One row per rule id: id, sev, msg, fix, group (the label of the page), kind (generated | regels | ingebouwd),
    hint (the kind of a generated rule) and count (how often the rule is in the files)."""
    files = [(kind, f) for kind in ("generated", "regels") for f in sorted((SCH / kind).glob("*/*.sch"))]
    trees = [(kind, f, etree.parse(str(f))) for kind, f in files]
    fixes = {d.get("id"): _text(d) for _, _, t in trees for d in t.iter(SCH_NS + "diagnostic")}
    rows: OrderedDict[str, dict] = OrderedDict()
    for kind, f, tree in trees:
        stem = f.stem.lstrip("_")
        group = f"NL-profiel: {GEN_CAT.get(stem, stem).lower()}" if kind == "generated" else f"Regels: {stem}"
        for a in tree.iter(SCH_NS + "assert", SCH_NS + "report"):
            rid = a.get("id")
            if not rid:
                continue
            if rid in rows:
                rows[rid]["count"] += 1
                continue
            fix = " ".join(fixes.get(d, "") for d in (a.get("diagnostics") or "").split()).strip()
            rows[rid] = {"id": rid, "sev": ROLE.get((a.get("role") or "").upper(), "error"), "msg": _text(a), "fix": fix,
                         "group": group, "kind": kind, "count": 1, "hint": (a.get("diagnostics") or "") if kind == "generated" else ""}
    for b in BUILTIN:
        rows[b["id"]] = {"fix": "", "kind": "ingebouwd", "count": 1, "hint": "", **b}
    return list(rows.values())


def effective(cfg: Settings, row: dict) -> dict:
    """A catalogue row as the settings leave it; 'changed' names the fields the settings touch."""
    also = names(row["id"], row["hint"])
    o = cfg.override(row["id"], also)
    res = cfg.rule(row["id"], row["sev"], row["msg"], row["fix"], also)
    sev, msg, fix = res if res else (None, row["msg"], row["fix"])
    return {**row, "sev": sev, "msg": msg, "fix": fix, "changed": [k for k in FIELDS if k in o]}


def _markdown(cfg: Settings, rows: list[dict]) -> str:
    cell = lambda s: s.replace("|", "\\|").replace("<", "&lt;")
    out = ["# De regels van de validator", "",
           "Gemaakt door `schematron/tools/settings.py --markdown`; niet met de hand wijzigen. De ernst en de teksten zijn die na",
           "`validator.toml`. Een … in een melding is een waarde uit het bestand. Zo pas je een regel aan: zie `validator.toml`.", ""]
    hand = [r for r in rows if r["kind"] != "generated"]
    for group in OrderedDict.fromkeys(r["group"] for r in hand):
        out += [f"## {group}", "", "| Regel | Ernst | Melding | Oplossing |", "|---|---|---|---|"]
        out += [f"| `{r['id']}` | {LABEL[r['sev']]} | {cell(r['msg'])} | {cell(r['fix'])} |" for r in hand if r["group"] == group]
        out.append("")
    out += ["## Regels uit de XSD van het NL-profiel", "",
            "Afgeleid uit de XSD door `xsd2sch.py`: per type of element een regel `XSD.<naam>...`. Hieronder per soort het aantal",
            "regels met een voorbeeld. Een hele soort stel je in met de naam in de eerste kolom, bijvoorbeeld `[regels.\"opl.waarde\"]`;",
            "een regel met zijn eigen id. De volledige lijst geeft `settings.py --csv`.", "",
            "| Soort | Regels | Ernst | Voorbeeld | Melding van het voorbeeld | Oplossing |", "|---|---|---|---|---|---|"]
    kinds: OrderedDict[str, list] = OrderedDict()
    for r in rows:
        if r["kind"] == "generated":
            kinds.setdefault(r["hint"], []).append(r)
    for hint, rs in kinds.items():
        sevs = ", ".join(OrderedDict.fromkeys(LABEL[r["sev"]] for r in rs))
        out.append(f"| `{hint}` | {len(rs)} | {sevs} | `{rs[0]['id']}` | {cell(rs[0]['msg'])} | {cell(rs[0]['fix'])} |")
    return "\n".join(out) + "\n"


def main() -> None:
    args = sys.argv[1:]
    extra = []
    while "--config" in args:
        i = args.index("--config")
        extra.append(args[i + 1])
        del args[i:i + 2]
    try:
        cfg = Settings(extra)
    except SettingsError as e:
        sys.exit(f"FOUT {e}")
    rows = [effective(cfg, r) for r in catalog()]
    unknown = cfg.unknown([r["id"] for r in rows] + [r["hint"] for r in rows if r["hint"]] + [OUTSIDE])
    for key in unknown:
        print(f"LET OP: '{key}' in de instellingen past bij geen enkele regel", file=sys.stderr)
    if "--csv" in args:
        w = csv.writer(sys.stdout, delimiter=";", lineterminator="\n")
        w.writerow(["regel", "ernst", "categorie", "soort", "melding", "oplossing", "aangepast"])
        for r in rows:
            w.writerow([r["id"], LABEL[r["sev"]], r["group"], r["kind"], r["msg"], r["fix"], ", ".join(r["changed"])])
    elif "--markdown" in args:
        sys.stdout.write(_markdown(cfg, rows))
    else:
        print(f"instellingen: {', '.join(str(f) for f in cfg.files) or 'geen bestand, alles standaard'}")
        print("server: " + ", ".join(f"{k} = {v}" for k, v in cfg.server.items()))
        changed = [r for r in rows if r["changed"]]
        print(f"{len(rows)} regels, waarvan {len(changed)} aangepast door de instellingen" + (":" if changed else ""))
        for r in changed[:60]:
            print(f"  {r['id']:45s} {LABEL[r['sev']]:13s} ({', '.join(r['changed'])})")
        if len(changed) > 60:
            print(f"  … en nog {len(changed) - 60}")
    sys.exit(1 if unknown else 0)


if __name__ == "__main__":
    main()
