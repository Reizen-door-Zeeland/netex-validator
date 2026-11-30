"""Download the central NeTEx exports of BISON/DOVA (data.ndovloket.nl/netex/enum) and the CHB export (data.ndovloket.nl/haltes)
and merge them into one lookup document for the Schematron rules: schematron/centraal/centraal.xml.

Usage: fetch_central.py [--no-download]
A download that fails (no internet) leaves the files of the last time in place; the merge then uses those.
"""
from __future__ import annotations

import gzip
import json
import re
import sys
import urllib.request
from pathlib import Path

from lxml import etree

BASE = "https://data.ndovloket.nl/netex/enum/"
CHB = "https://data.ndovloket.nl/haltes/"
CHB_NS = "{http://bison.connekt.nl/tmi8/chb/msg}"
ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / "schematron" / "centraal"
NETEX = "http://www.netex.org.uk/netex"


def fetch(url: str, target: Path) -> int:
    """Writes the download next to the target first, so that a broken download never replaces a good file."""
    data = urllib.request.urlopen(url, timeout=300).read()
    if target.suffix != ".gz":
        data = gzip.decompress(data)
    else:
        gzip.decompress(data)       # only to see that the file is complete
    part = target.with_name(target.name + ".part")
    part.write_bytes(data)
    part.replace(target)
    return len(data)


def download_chb() -> None:
    listing = urllib.request.urlopen(CHB, timeout=60).read().decode("utf-8", "replace")
    names = sorted(set(re.findall(r'href="(ExportCHB_[0-9-]+\.xml\.gz)"', listing)))
    if not names:
        raise RuntimeError(f"geen ExportCHB-bestand gevonden op {CHB}")
    if not (OUT / names[-1]).exists():
        size = fetch(CHB + names[-1], OUT / names[-1])
        print(f"opgehaald: {names[-1]} ({size // 1024} kB)", file=sys.stderr)
    for old in OUT.glob("ExportCHB_*.xml.gz"):
        if old.name != names[-1]:
            old.unlink()


def download() -> None:
    listing = urllib.request.urlopen(BASE, timeout=60).read().decode("utf-8", "replace")
    names = sorted(set(re.findall(r'href="(NeTEx_[A-Za-z0-9_.-]+\.xml\.gz)"', listing)))
    latest: dict[str, str] = {}
    for n in names:      # one file per kind: the last (dated) name wins
        latest[re.sub(r"_\d{4}-\d{2}-\d{2}", "", n)] = n
    for kind, n in latest.items():
        size = fetch(BASE + n, OUT / n[:-3])
        for old in OUT.glob(kind.replace(".xml.gz", "") + "*.xml"):
            if old.name != n[:-3]:
                old.unlink()
        print(f"opgehaald: {n} ({size // 1024} kB)", file=sys.stderr)
    download_chb()


def merge() -> None:
    root = etree.Element("centraal")
    for f in sorted(OUT.glob("NeTEx_*.xml")):
        doc = etree.parse(str(f)).getroot()
        doc.set("bron", f.name)
        root.append(doc)
    # CHB stop places and quays as bare NeTEx elements, so that references to them can be resolved
    exports = sorted(OUT.glob("ExportCHB_*.xml.gz"))
    chb = OUT / "chb.json"          # from before the CHB export was downloaded here: used when there is no export
    if exports:
        site = etree.SubElement(root, f"{{{NETEX}}}SiteFrame", bron="CHB " + exports[-1].name)
        with gzip.open(exports[-1], "rb") as f:
            for _, place in etree.iterparse(f, tag=CHB_NS + "stopplace"):
                sp = etree.SubElement(site, f"{{{NETEX}}}StopPlace", id="NL:CHB:StopPlace:" + place.findtext(f"{CHB_NS}ID").rsplit(":", 1)[-1], version="any")
                for q in place.iter(CHB_NS + "quay"):
                    etree.SubElement(sp, f"{{{NETEX}}}Quay", version="any",
                                     id=q.findtext(f"{CHB_NS}quaycode") or "NL:CHB:Quay:" + q.findtext(f"{CHB_NS}ID").rsplit(":", 1)[-1])
                place.clear()
    elif chb.exists():
        site = etree.SubElement(root, f"{{{NETEX}}}SiteFrame", bron="CHB " + json.loads(chb.read_text(encoding="utf-8")).get("source", ""))
        places = json.loads(chb.read_text(encoding="utf-8"))["places"]
        for p in places:
            sp = etree.SubElement(site, f"{{{NETEX}}}StopPlace", id=f"NL:CHB:StopPlace:{p['id']}" if not str(p["id"]).startswith("NL:") else p["id"], version="any")
            for q in p["quays"]:
                etree.SubElement(sp, f"{{{NETEX}}}Quay", id=q.get("quaycode") or f"NL:CHB:Quay:{q['code']}", version="any")
    etree.ElementTree(root).write(str(OUT / "centraal.xml"), encoding="utf-8", xml_declaration=True)
    print(f"centraal.xml: {len(root)} bronnen, {(OUT / 'centraal.xml').stat().st_size // 1024} kB", file=sys.stderr)


if __name__ == "__main__":
    OUT.mkdir(parents=True, exist_ok=True)
    if "--no-download" not in sys.argv:
        try:
            download()
        except Exception as e:      # no internet, or the site is down: go on with what is there
            print(f"LET OP: ophalen mislukt ({str(e)[:200]}); de bestanden van de vorige keer blijven in gebruik", file=sys.stderr)
    if not list(OUT.glob("NeTEx_*.xml")):
        sys.exit("FOUT geen centrale lijsten: zonder schematron/centraal/centraal.xml werken de regels niet")
    merge()
