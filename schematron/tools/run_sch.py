"""Run a Schematron schema on XML files (SchXslt 2.0 transpiler + SaxonC-HE); prints failed asserts per file.

Usage: run_sch.py <schema.sch> <file.xml> [...]   (--max N limits the messages printed per file)
"""
from __future__ import annotations

import os
import hashlib
import sys
import time
from collections import Counter
from pathlib import Path

from lxml import etree
from saxonche import PySaxonProcessor

LIB = Path(__file__).resolve().parents[1] / "lib" / "xslt" / "2.0"
SVRL = {"svrl": "http://purl.oclc.org/dsdl/svrl"}


class Validator:
    def __init__(self, schema: Path):
        self.proc = PySaxonProcessor(license=False)
        xslt = self.proc.new_xslt30_processor()
        t0 = time.time()
        compiled = xslt.compile_stylesheet(stylesheet_file=str(LIB / "pipeline-for-svrl.xsl")).transform_to_string(source_file=str(schema))
        # Next to the schema, so that relative doc() paths in the rules resolve. Each process writes its own file: two
        # validators starting at the same moment used to read each other's half-written stylesheet (found 2026-11-29).
        xsl = Path(schema).with_name(f"{Path(schema).stem}.{os.getpid()}.xsl")
        xsl.write_text(compiled, encoding="utf-8")
        try:
            self.exe = xslt.compile_stylesheet(stylesheet_file=str(xsl))
        finally:
            xsl.unlink(missing_ok=True)
        self.compile_seconds = time.time() - t0

    def run(self, xml: Path | None = None, text: str | None = None, hints: bool = False) -> list[tuple]:
        """Failed asserts as (id, location, message); with hints=True also the advice how to solve it (the diagnostics of the rule)."""
        if text is not None:
            node = self.proc.parse_xml(xml_text=text)
            out = self.exe.transform_to_string(xdm_node=node)
        else:
            out = self.exe.transform_to_string(source_file=str(xml))
        svrl = etree.fromstring(out.encode("utf-8"))
        res = []
        pattern = ""
        for f in svrl.iter("{%s}active-pattern" % SVRL["svrl"], "{%s}failed-assert" % SVRL["svrl"], "{%s}successful-report" % SVRL["svrl"]):
            if f.tag.endswith("active-pattern"):
                pattern = f.get("id") or f.get("name") or ""
                continue
            # a rule without an id (the BISON rules) is named after its pattern plus a short hash of its test
            rid = f.get("id") or f"{pattern}.{hashlib.sha1((f.get('test') or '').encode('utf-8')).hexdigest()[:4]}"
            fid = rid + (f" {f.get('role')}" if f.get("role") else "")
            flat = lambda nodes: " ".join(" ".join("".join(n.itertext()) for n in nodes).split())
            row = (fid, f.get("location", ""), flat(f.findall("svrl:text", SVRL)))
            res.append(row + (flat(f.findall("svrl:diagnostic-reference", SVRL)),) if hints else row)
        return res


def main() -> None:
    args = sys.argv[1:]
    limit = 15
    if "--max" in args:
        i = args.index("--max")
        limit = int(args[i + 1])
        del args[i:i + 2]
    v = Validator(Path(args[0]))
    print(f"schema gecompileerd in {v.compile_seconds:.1f} s", file=sys.stderr)
    bad = 0
    for f in args[1:]:
        t0 = time.time()
        fails = v.run(Path(f))
        bad += bool(fails)
        print(f"{'FOUT' if fails else 'ok  '} {f}: {len(fails)} meldingen ({time.time() - t0:.1f} s)")
        for (fid, msg), n in Counter((fid, m) for fid, _, m in fails).most_common(limit):
            print(f"    {n:5d}x [{fid}] {msg[:200]}")
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
