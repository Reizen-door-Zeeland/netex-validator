"""Validate NeTEx-NL files with the Schematron rules of the profile version of the file (schematron/nl-<version>.sch).

Usage: validate.py <file.xml>... [--max N] [--config extra.toml]
The severity per rule and the rules that are switched off come from validator.toml (settings.py).
"""
from __future__ import annotations

import re
import sys
import time
from collections import Counter, defaultdict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from run_sch import Validator  # noqa: E402
import settings  # noqa: E402

SCH = Path(__file__).resolve().parents[1]
STRUCT = {"9.3.0": "nl-9.3.0.sch", "9.4.0": "nl-9.4.0.sch", "9.4.1": "nl-9.4.1-draft.sch"}


def version_of(path: Path) -> str:
    head = path.open(encoding="utf-8", errors="replace").read(20000)
    m = re.search(r"<(?:\w+:)?TypeOfFrameRef\b[^>]*\bversion(Ref)?=\"([\d.]+)\"", head)
    if not m:
        return "?"
    return "9.4.1" if m.group(1) else m.group(2)      # versionRef on the TypeOfFrameRef is the 9.4.1 way of writing (the draft XSD still fixes it to 9.4.0)


def main() -> None:
    args = sys.argv[1:]
    limit = 10
    if "--max" in args:
        i = args.index("--max"); limit = int(args[i + 1]); del args[i:i + 2]
    extra = []
    while "--config" in args:
        i = args.index("--config"); extra.append(args[i + 1]); del args[i:i + 2]
    try:
        cfg = settings.Settings(extra)
    except settings.SettingsError as e:
        sys.exit(f"FOUT {e}")
    hints = {r["id"]: r["hint"] for r in settings.catalog()}
    cache: dict[str, Validator] = {}
    get = lambda p: cache.setdefault(str(p), Validator(p))
    per_rule = defaultdict(Counter)       # rule id -> files -> count
    for f in map(Path, args):
        ver = version_of(f)
        struct = STRUCT.get(ver)
        print(f"\n== {f.name} (versie {ver}, {f.stat().st_size / 1048576:.1f} MB)")
        for label, schema in (("regels", SCH / struct if struct else None),):
            if schema is None:
                print(f"   {label}: geen Schematron voor versie {ver}")
                continue
            t0 = time.time()
            try:
                raw = get(schema).run(f)
            except Exception as e:      # report and go on with the next file
                print(f"   {label}: MISLUKT ({str(e)[:200]})")
                continue
            fails = []          # the id with the severity after the settings; rules that are switched off fall out
            for fid, loc, msg in raw:
                rid, _, role = fid.partition(" ")
                res = cfg.rule(rid, settings.ROLE.get(role.upper(), "error"), msg, "", settings.names(rid, hints.get(rid, "")))
                if res:
                    fails.append((f"{rid} {settings.LABEL[res[0]]}", loc, res[1]))
            err = sum(1 for fid, _, _ in fails if fid.endswith(" fout"))
            print(f"   {label}: {len(fails)} meldingen, waarvan {err} fout ({time.time() - t0:.0f} s)")
            by = Counter(fid for fid, _, _ in fails)
            example = {}
            for fid, _, msg in fails:
                example.setdefault(fid, msg)
            for fid, n in by.most_common(limit):
                per_rule[fid][f.name] += n
                print(f"      {n:6d}x [{fid}] {example[fid][:170]}")
            for fid, n in by.most_common()[limit:]:
                per_rule[fid][f.name] += n
    print("\n== per regel: aantal bestanden / meldingen")
    for fid, files in sorted(per_rule.items(), key=lambda kv: (-len(kv[1]), -sum(kv[1].values()))):
        print(f"   {len(files):3d} bestanden {sum(files.values()):7d}x  {fid}")


if __name__ == "__main__":
    main()
