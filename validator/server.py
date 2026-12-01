#!/usr/bin/env python3
"""NeTEx-NL validator with a web page: upload a file, get the errors and warnings with their place in the file.

  .venv/bin/python validator/server.py [--port 8766] [--host 127.0.0.1] [--config extra.toml]
then open http://127.0.0.1:8766  (local only; uploaded files stay in a temporary folder and are removed again)

Checks, in this order:
  1. XML        the file must be well-formed
  2. CEN XSD    structure according to the CEN NeTEx schema (without the key constraints: central objects are not in the file)
  3. Regels     the Schematron rules of the NL profile version of the file (schematron/nl-<versie>.sch)
The severity and the texts of every rule, the port and the limits come from validator.toml (schematron/tools/settings.py).
Next to the messages the page shows what is in the file (tab "Inhoud", built by inhoud.py): lines, booking rules, service
hours, points, stops, vehicles, and the areas and stops on a map.
"""
from __future__ import annotations

import argparse
import csv
import gzip
import io
import json
import queue
import re
import shutil
import sys
import tempfile
import threading
import time
import uuid
import zipfile
from collections import Counter, OrderedDict
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import parse_qs, unquote, urlparse

from lxml import etree

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
SCH = ROOT / "schematron"
sys.path.insert(0, str(SCH / "tools"))
from run_sch import Validator  # noqa: E402
import settings  # noqa: E402
sys.path.insert(0, str(HERE))
import inhoud  # noqa: E402

CFG = settings.Settings()      # main() loads it again with the files of --config
VERSIONS = OrderedDict([("9.3.0", "nl-9.3.0.sch"), ("9.4.0", "nl-9.4.0.sch"), ("9.4.1-draft", "nl-9.4.1-draft.sch")])
# The rules BISON publishes itself (github.com/BISONNL/NeTEx-NL, folder sch on master), copied unchanged and used for every 9.4.x file.
# BISON has no rules for 9.3.0 and none for flex. They carry no severity; validator.toml makes them warnings.
# The vehicle rules on master cannot run: voertuigen-export.sch includes files that were moved away in January 2026. The branch
# schematron_fixes (September 2025) is the last BISON state in which that set is complete, so the vehicle rules come from there.
BISON = SCH / "bison"
BISON_KIND = {"NL_TT_BASELINE": ("master", "DRG/dienstregeling-export.sch"), "NL_VEHICLES": ("voertuigen", "voertuigen-export.sch"),
              "NL_VEH_RESOURCE": ("voertuigen", "voertuigen-export.sch")}
BISON_STATE = {"master": "BISON master", "voertuigen": "BISON-branch schematron_fixes, september 2025"}
FRAME_VERSION = {"9.3.0": "9.3.0", "9.4.0": "9.4.0", "9.4.1": "9.4.1-draft"}
MAX_UPLOAD = 1024 * 1024 * 1024
STEP = re.compile(r"/Q\{([^}]*)\}([^\[/]+)\[(\d+)\]")
NS_TEXT = re.compile(r"\{http://[^}]*\}")

JOBS: OrderedDict[str, dict] = OrderedDict()
LOCK = threading.Lock()
QUEUE: queue.Queue = queue.Queue()


class Locator:
    """Finds the element of a Schematron location path, with a cache per path prefix."""

    def __init__(self, tree):
        self.root = tree.getroot()
        self.nodes: dict[str, object] = {}
        self.kids: dict[tuple[str, str], list] = {}

    def find(self, location: str):
        steps = STEP.findall(location)
        node, path = None, ""
        for i, (ns, name, idx) in enumerate(steps):
            parent_path = path
            path += f"/{{{ns}}}{name}[{idx}]"
            hit = self.nodes.get(path)
            if hit is None:
                tag = f"{{{ns}}}{name}" if ns else name
                if i == 0:
                    hit = self.root if self.root.tag == tag else None
                else:
                    key = (parent_path, tag)
                    if key not in self.kids:
                        self.kids[key] = [c for c in node if c.tag == tag]
                    lst = self.kids[key]
                    hit = lst[int(idx) - 1] if int(idx) <= len(lst) else None
                if hit is None:
                    return node
                self.nodes[path] = hit
            node = hit
        return node


def local(el) -> str:
    return etree.QName(el).localname if isinstance(el.tag, str) else "?"


def place(el, cache: dict | None = None) -> dict:
    """Line, readable path and the nearest object with an id. The cache holds the result per ancestor (large files)."""
    if el is None:
        return {"line": None, "path": "", "obj": "", "type": "(bestand)"}
    cache = {} if cache is None else cache
    chain = []
    node = el
    while node is not None and node not in cache:
        chain.append(node)
        node = node.getparent()
    for node in reversed(chain):
        parent = node.getparent()
        name = local(node)
        part = name
        if parent is not None:
            n = 1 + sum(1 for _ in node.itersiblings(tag=node.tag, preceding=True))
            nxt = node.getnext()
            if n > 1 or (nxt is not None and nxt.tag == node.tag):
                part = f"{name}[{n}]"
        ppath, pobj, ptyp = cache[parent] if parent is not None else ("", "", "")
        if node.get("id"):
            pobj, ptyp = f"{name} {node.get('id')}", name
        cache[node] = (f"{ppath}/{part}" if ppath else part, pobj, ptyp)
    path, obj, typ = cache[el]
    return {"line": el.sourceline, "path": path, "obj": obj, "type": typ or local(el)}


def unpack(raw: Path, name: str, folder: Path) -> Path:
    """Stores the upload under its own file name (the rules look at the name); unpacks .gz and .zip."""
    name = re.sub(r"[^\w.\-+ ()]", "_", Path(name).name) or "upload.xml"
    with raw.open("rb") as f:
        magic = f.read(4)
    if magic[:2] == b"\x1f\x8b":
        name = name[:-3] if name.lower().endswith(".gz") else name
        target = folder / (name if name.lower().endswith(".xml") else name + ".xml")
        with gzip.open(raw, "rb") as src, target.open("wb") as dst:
            shutil.copyfileobj(src, dst)
    elif magic[:2] == b"PK":
        with zipfile.ZipFile(raw) as z:
            members = [m for m in z.infolist() if m.filename.lower().endswith(".xml") and not m.is_dir()]
            if not members:
                raise ValueError("het zip-bestand bevat geen .xml-bestand")
            if len(members) > 1:
                raise ValueError(f"het zip-bestand bevat {len(members)} xml-bestanden; upload ze los")
            target = folder / (re.sub(r"[^\w.\-+ ()]", "_", Path(members[0].filename).name) or "upload.xml")
            with z.open(members[0]) as src, target.open("wb") as dst:
                shutil.copyfileobj(src, dst)
    else:
        target = folder / name
        raw.rename(target)
        return target
    raw.unlink()
    return target


OUTSIDE = re.compile(r"^XSD\.[^.]+\.kind$")
OUTSIDE_RULE = settings.OUTSIDE


def outside_text(msg: str) -> str:
    """'<parent> bevat een element dat niet in het NL-profiel zit; ...: <names>' -> '<names> in <parent>'."""
    parent, sep, _ = msg.partition(" bevat een element")
    names = msg.rsplit(": ", 1)[-1] if ": " in msg else ""
    return f"{names} in {parent}" if sep and names else msg


def state_of(sevs: list) -> str:
    return "fout" if "error" in sevs else "waarschuwing" if "warning" in sevs else "ok"


def count_note(sevs: list) -> str:
    """'12 meldingen', plus how many validator.toml left out."""
    off = sevs.count(None)
    return f"{len(sevs) - off} meldingen" + (f", {off} weggelaten door de instellingen" if off else "")


class Worker(threading.Thread):
    """All parsing and Saxon work runs in this one thread, one file at a time."""

    def __init__(self):
        super().__init__(daemon=True)
        self.cen = None
        self.cen_error = ""
        self.validators: dict[str, Validator] = {}
        self.catalog = {r["id"]: r for r in settings.catalog()}

    def add(self, msgs: list[dict], rule: str, sev: str, cat: str, msg: str, fix: str, where: dict) -> str | None:
        """Adds a message as validator.toml wants it; returns its severity, None when the rule is switched off."""
        res = CFG.rule(rule, sev, msg, fix, settings.names(rule, self.catalog.get(rule, {}).get("hint", "")))
        if res is None:
            return None
        msgs.append({"rule": rule, "sev": res[0], "cat": cat, "msg": res[1], "fix": res[2], **where})
        return res[0]

    def run(self):
        try:
            self.cen = etree.XMLSchema(etree.parse(str(CFG.path("cen_xsd"))))
        except Exception as e:
            self.cen_error = str(e)[:300]
        while True:
            job = QUEUE.get()
            try:
                self.process(job)
            except Exception as e:
                job.update(status="error", error=str(e)[:500])
            job["finished"] = time.time()

    def process(self, job: dict):
        msgs: list[dict] = []
        steps: list[dict] = []
        seen: dict = {}
        job["step"] = "Bestand inlezen"
        path = unpack(job["raw"], job["name"], job["folder"])
        job.update(path=path, name=path.name, size=path.stat().st_size)

        t0 = time.time()
        try:
            tree = etree.parse(str(path), etree.XMLParser(resolve_entities=False, no_network=True, huge_tree=True))
        except etree.XMLSyntaxError as e:
            self.add(msgs, "XML.welgevormd", "error", "XML", f"Het bestand is geen geldige XML: {e.msg}", "",
                     {"line": e.lineno, "path": "", "obj": "", "type": "(bestand)"})
            steps.append({"name": "XML", "state": "fout", "seconds": time.time() - t0, "note": "niet welgevormd; de andere controles zijn overgeslagen"})
            return self.finish(job, msgs, steps, "?")
        root = tree.getroot()
        steps.append({"name": "XML", "state": "ok", "seconds": time.time() - t0, "note": f"{sum(1 for _ in root.iter()):,} elementen".replace(",", ".")})

        # what is in the file, for the "Inhoud" tab of the page; a file this cannot read is still validated
        try:
            job["content"], job["geo"] = inhoud.summarise(tree), inhoud.geo(tree)
            job["timetable"] = inhoud.timetable(tree)            # for departure boards; None for a file without departure times
            if job["timetable"]:
                job["content"]["board"] = {"first": job["timetable"]["first_date"], "last": job["timetable"]["last_date"]}
        except Exception as e:
            job["content"], job["geo"] = {"error": str(e)[:300]}, {"areas": [], "stops": [], "routes": [], "lines": []}

        frame_ref = next((e for e in root.iter("{*}TypeOfFrameRef") if e.get("version") or e.get("versionRef")), None)
        found = (frame_ref.get("version") or frame_ref.get("versionRef")) if frame_ref is not None else None
        # versionRef on the TypeOfFrameRef is the 9.4.1 way of writing
        auto = "9.4.1-draft" if frame_ref is not None and frame_ref.get("versionRef") else FRAME_VERSION.get(found or "")
        version = job["version"] if job["version"] in VERSIONS else auto
        job["found_version"] = found or ""
        job["netex_version"] = root.get("version") or ""
        # a file may start with central frames (codespaces, lists): the kind of file is its vehicle or baseline frame
        kinds = [e.get("ref").rsplit(":", 1)[-1] for e in root.iter("{*}TypeOfFrameRef") if e.get("ref")]
        job["frame_type"] = next((k for want in ("NL_VEHICLES", "NL_TT_BASELINE") for k in kinds if k == want), kinds[0] if kinds else "")

        if job["cen"]:
            job["step"] = "CEN XSD"
            t0 = time.time()
            if self.cen is None:
                steps.append({"name": "CEN XSD", "state": "overgeslagen", "seconds": 0, "note": self.cen_error or "schema niet geladen"})
            else:
                self.cen.validate(tree)
                # without the key constraints: a reference to a central object (BISON codespace, CHB quay) has no target in
                # the file. libxml2 only checks them once the structure is valid, so they show up in an otherwise clean file.
                log = [e for e in self.cen.error_log if "_IDC" not in e.type_name]
                sevs = []
                for e in log:
                    el = None
                    if e.path:
                        try:
                            hit = tree.xpath(e.path)
                            el = hit[0] if hit else None
                        except Exception:
                            el = None
                    where = place(el, seen)
                    if el is None:
                        where["line"] = e.line
                    kind = e.type_name.replace("SCHEMAV_", "").replace("CVC_", "").lower()
                    sevs.append(self.add(msgs, f"CEN.{kind}", "error", "CEN XSD", NS_TEXT.sub("", e.message), "", where))
                steps.append({"name": "CEN XSD", "state": state_of(sevs), "seconds": time.time() - t0, "note": count_note(sevs)})

        job["step"] = "Regels van het NL-profiel"
        t0 = time.time()
        if version is None:
            note = (f"versie {found} van het NL-profiel is niet bekend" if found else "geen TypeOfFrameRef met een versie gevonden") + "; kies zelf een versie"
            self.add(msgs, "PROFIEL.versie", "error", "XML", f"De regels van het NL-profiel zijn niet uitgevoerd: {note}.", "",
                     {"line": None, "path": "", "obj": "", "type": "(bestand)"})
            steps.append({"name": "Regels", "state": "overgeslagen", "seconds": 0, "note": note})
        else:
            if version not in self.validators:
                job["step"] = f"Regels van versie {version} laden"
                self.validators[version] = Validator(SCH / VERSIONS[version])
            job["step"] = f"Regels van het NL-profiel {version}"
            fails = self.validators[version].run(path, hints=True)
            loc = Locator(tree)
            sevs = []
            for fid, location, text, fix in fails:
                rid, _, role = fid.partition(" ")
                if CFG.rule(rid, "error", "", "", settings.names(rid, self.catalog.get(rid, {}).get("hint", ""))) is None:
                    sevs.append(None)       # switched off: no need to look up its place
                    continue
                where = place(loc.find(location), seen)
                attr = re.search(r"/@(?:Q\{[^}]*\})?([\w.\-]+)$", location)
                if attr:
                    where["path"] += f"/@{attr.group(1)}"
                sevs.append(self.add(msgs, rid, settings.ROLE.get(role.upper(), "error"), self.catalog.get(rid, {}).get("group", "Regels"), text, fix, where))
            steps.append({"name": "Regels", "state": state_of(sevs), "seconds": time.time() - t0, "note": f"{count_note(sevs)} ({VERSIONS[version]})"})
        self.bison(job, tree, path, version, msgs, steps, seen)
        self.finish(job, msgs, steps, version or "?")

    def bison(self, job: dict, tree, path: Path, version: str | None, msgs: list[dict], steps: list[dict], seen: dict):
        root = tree.getroot()
        skip = lambda note: steps.append({"name": "BISON-regels", "state": "overgeslagen", "seconds": 0, "note": note})
        if version is None:
            return skip("profielversie onbekend")
        state, export = BISON_KIND.get(job.get("frame_type", ""), (None, None))
        schema = BISON / state / export if export and version.startswith("9.4") else None
        if schema is None or not schema.exists():
            return skip(f"BISON heeft geen regels voor versie {version}" if export else "BISON heeft geen regels voor dit soort bestand")
        if next(root.iter("{*}FlexibleLine", "{*}FlexibleStopPlace", "{*}FlexibleServiceProperties", "{*}TemplateServiceJourney"), None) is not None:
            return skip("flexbestand: BISON heeft alleen regels voor de gewone dienstregeling")
        job["step"] = "Regels van BISON"
        t0 = time.time()
        key = f"bison:{schema}"
        try:
            if key not in self.validators:
                self.validators[key] = Validator(schema)
            fails = self.validators[key].run(path)
        except Exception as e:      # the BISON rules are used unchanged; a defect in them must not stop the validation
            return steps.append({"name": "BISON-regels", "state": "overgeslagen", "seconds": time.time() - t0,
                                 "note": f"deze regelset van BISON werkt niet: {str(e).splitlines()[0][:160]}"})
        loc = Locator(tree)
        sevs = []
        for fid, location, text in fails:
            rid, _, role = fid.partition(" ")
            parts = rid.split(".")
            sevs.append(self.add(msgs, f"BISON.{rid}", settings.ROLE.get(role.upper(), "error"), f"BISON: {parts[1] if len(parts) > 2 else 'bestand'}", text, "",
                                 place(loc.find(location), seen)))
        steps.append({"name": "BISON-regels", "state": state_of(sevs), "seconds": time.time() - t0,
                      "note": f"{count_note(sevs)} ({BISON_STATE[state]}, {Path(export).name})"})

    def finish(self, job: dict, msgs: list[dict], steps: list[dict], version: str):
        groups: OrderedDict[str, dict] = OrderedDict()
        for m in msgs:
            # every element outside the NL profile is one rule per parent element (XSD.<parent>.kind): shown as one group,
            # with a short text per row so that the page can fold the same element in the same parent into one row
            outside = OUTSIDE.match(m["rule"])
            key, text = (OUTSIDE_RULE, outside_text(m["msg"])) if outside else (m["rule"], m["msg"])
            g = groups.get(key)
            if g is None:
                g = groups[key] = {"rule": key, "sev": m["sev"], "cat": m["cat"], "fix": m.get("fix", ""), "count": 0, "types": Counter(), "items": [], "texts": Counter()}
            g["count"] += 1
            g["types"][m["type"]] += 1
            g["texts"][text] += 1
            if len(g["items"]) < CFG.server["max_meldingen_per_regel"]:
                g["items"].append({**{k: m[k] for k in ("line", "path", "obj", "type")}, "msg": text})
        out = []
        for g in groups.values():
            texts = g.pop("texts")
            g["same_text"] = len(texts) == 1
            g["sample"] = texts.most_common(1)[0][0]
            if g["rule"] == OUTSIDE_RULE:
                g["same_text"], g["sample"] = False, "Elementen die niet in het NL-profiel zitten; afnemers van het profiel negeren ze"
            g["types"] = dict(g["types"].most_common())
            out.append(g)
        out.sort(key=lambda g: (("error", "warning", "info").index(g["sev"]), -g["count"]))
        types = Counter()
        for m in msgs:
            types[m["type"]] += 1
        job["messages"] = msgs
        job["result"] = {
            "version": version, "found_version": job.get("found_version", ""), "netex_version": job.get("netex_version", ""),
            "frame_type": job.get("frame_type", ""), "rules": VERSIONS.get(version, ""), "steps": steps,
            "errors": sum(1 for m in msgs if m["sev"] == "error"), "warnings": sum(1 for m in msgs if m["sev"] == "warning"), "infos": sum(1 for m in msgs if m["sev"] == "info"),
            "groups": out, "types": dict(types.most_common(40)), "max_items": CFG.server["max_meldingen_per_regel"],
        }
        job["status"] = "done"


def public(job: dict) -> dict:
    d = {k: job.get(k) for k in ("id", "name", "size", "status", "step", "error")}
    d["seconds"] = (job.get("finished") or time.time()) - job["started"]
    d["waiting"] = sum(1 for j in JOBS.values() if j["status"] == "busy" and j["started"] < job["started"])
    if job["status"] == "done":
        d["result"] = job["result"]
    return d


def drop_old():
    with LOCK:
        done = [j for j in JOBS.values() if j["status"] != "busy"]
        for j in done[:-max(1, CFG.server["bewaar_uploads"])]:
            shutil.rmtree(j["folder"], ignore_errors=True)
            JOBS.pop(j["id"], None)


class Handler(BaseHTTPRequestHandler):
    server_version = "netex-validator"

    def log_message(self, *a):
        pass

    def send(self, code: int, body: bytes, ctype: str = "application/json; charset=utf-8", extra: dict | None = None):
        self.send_response(code)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Cache-Control", "no-store")
        for k, v in (extra or {}).items():
            self.send_header(k, v)
        self.end_headers()
        self.wfile.write(body)

    def json(self, obj, code: int = 200):
        self.send(code, json.dumps(obj, ensure_ascii=False).encode("utf-8"))

    def local_only(self) -> bool:
        host = (self.headers.get("Host") or "").split(":")[0]
        if host in ("127.0.0.1", "localhost"):
            return True
        self.json({"error": "alleen lokaal bereikbaar"}, 403)
        return False

    def do_GET(self):
        if not self.local_only():
            return
        url = urlparse(self.path)
        q = parse_qs(url.query)
        if url.path == "/":
            return self.send(200, (HERE / "index.html").read_bytes(), "text/html; charset=utf-8")
        if url.path == "/api/info":
            return self.json({"versions": list(VERSIONS), "cen": CFG.path("cen_xsd").exists()})
        m = re.fullmatch(r"/api/job/([0-9a-f]+)(/context|/csv|/content|/geo|/departures)?", url.path)
        job = JOBS.get(m.group(1)) if m else None
        if job is None:
            return self.json({"error": "niet gevonden"}, 404)
        if not m.group(2):
            return self.json(public(job))
        if m.group(2) == "/departures":
            if not job.get("timetable"):
                return self.json({"error": "dit bestand heeft geen ritten met een vertrektijd"}, 404)
            return self.json(inhoud.departures(job["timetable"], q.get("stop", [""])[0], q.get("date", [""])[0][:10]))
        if m.group(2) in ("/content", "/geo"):
            return self.json(job.get(m.group(2)[1:]) or {"error": "nog niet beschikbaar"})
        if m.group(2) == "/context":
            line = int(q.get("line", ["1"])[0])
            if "lines" not in job:
                job["lines"] = job["path"].read_text(encoding="utf-8", errors="replace").splitlines()
            lines = job["lines"]
            first = max(1, line - 3)
            last = min(len(lines), line + 14)
            return self.json({"first": first, "line": line, "lines": [l[:600] for l in lines[first - 1:last]]})
        buf = io.StringIO()
        w = csv.writer(buf, delimiter=";")
        w.writerow(["ernst", "regel", "categorie", "regelnummer", "object", "pad", "melding", "oplossing"])
        for x in job.get("messages", []):
            w.writerow([{"error": "fout", "warning": "waarschuwing", "info": "informatie"}[x["sev"]], x["rule"], x["cat"], x["line"] or "", x["obj"], x["path"], x["msg"], x.get("fix", "")])
        name = re.sub(r"[^\w.\-]", "_", Path(job["name"]).stem) + "-validatie.csv"
        self.send(200, ("﻿" + buf.getvalue()).encode("utf-8"), "text/csv; charset=utf-8", {"Content-Disposition": f'attachment; filename="{name}"'})

    def do_POST(self):
        if not self.local_only():
            return
        url = urlparse(self.path)
        name = self.headers.get("X-Filename")       # a custom header: a page of another site cannot send this without our consent
        if url.path != "/api/validate" or not name:
            return self.json({"error": "niet gevonden"}, 404)
        size = int(self.headers.get("Content-Length") or 0)
        if not 0 < size <= MAX_UPLOAD:
            return self.json({"error": "leeg of te groot bestand"}, 400)
        q = parse_qs(url.query)
        folder = Path(tempfile.mkdtemp(prefix="netex-validator-"))
        raw = folder / "upload.bin"
        with raw.open("wb") as f:
            left = size
            while left:
                chunk = self.rfile.read(min(left, 1 << 20))
                if not chunk:
                    break
                f.write(chunk)
                left -= len(chunk)
        if left:
            shutil.rmtree(folder, ignore_errors=True)
            return self.json({"error": "upload afgebroken"}, 400)
        job = {"id": uuid.uuid4().hex[:12], "name": unquote(name), "size": size, "status": "busy", "step": "In de wachtrij", "error": None,
               "started": time.time(), "finished": None, "folder": folder, "raw": raw,
               "version": q.get("version", ["auto"])[0], "cen": q.get("cen", ["1"])[0] == "1"}
        with LOCK:
            JOBS[job["id"]] = job
        drop_old()
        QUEUE.put(job)
        self.json(public(job))


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--port", type=int, help="overrides poort in validator.toml")
    ap.add_argument("--host", help="overrides adres in validator.toml")
    ap.add_argument("--config", action="append", default=[], help="a settings file laid over validator.toml; may be repeated")
    args = ap.parse_args()
    global CFG
    try:
        CFG = settings.Settings(args.config)
    except settings.SettingsError as e:
        sys.exit(f"FOUT {e}")
    rows = settings.catalog()
    for key in CFG.unknown([r["id"] for r in rows] + [r["hint"] for r in rows if r["hint"]] + [settings.OUTSIDE]):
        print(f"LET OP: '{key}' in de instellingen past bij geen enkele regel", file=sys.stderr)
    port = args.port or CFG.server["poort"]
    Worker().start()
    srv = ThreadingHTTPServer((args.host or CFG.server["adres"], port), Handler)
    print(f"NeTEx-validator op http://{"localhost" if srv.server_address[0] == "0.0.0.0" else srv.server_address[0]}:{port}")
    try:
        srv.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        for j in JOBS.values():
            shutil.rmtree(j["folder"], ignore_errors=True)


if __name__ == "__main__":
    main()
