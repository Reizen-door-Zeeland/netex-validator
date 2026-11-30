"""Derive Schematron rules from the NeTEx-NL profile XSD.

The NL XSD is a closed schema of its own (not a restriction of the CEN types): per element it says which children and
attributes are allowed, which are required, in which order, and which values (enumerations, patterns, fixed values, built-in
types) they take. This script turns exactly that into Schematron (XSLT 2 query binding), so the NL XSD is no longer needed next
to the CEN XSD. The identity constraints (key / keyref / unique) of `netex-nl-met-constraints.xsd` become rules with xsl:key.

Usage: xsd2sch.py <netex-nl-met-constraints.xsd> <out.sch>
"""
from __future__ import annotations

import re
import sys
from collections import defaultdict
from pathlib import Path

from lxml import etree

XS = "http://www.w3.org/2001/XMLSchema"
NETEX = "http://www.netex.org.uk/netex"
GML = "http://www.opengis.net/gml/3.2"
PREFIX = {NETEX: "netex", GML: "gml"}
UNBOUNDED = 10**9

# XSD built-in types that XPath 2 can check with "castable as"; string-like types need no check
CASTABLE = {"integer", "nonNegativeInteger", "positiveInteger", "int", "long", "short", "decimal", "double", "float", "boolean",
            "dateTime", "date", "time", "duration", "gYear", "anyURI", "NMTOKEN", "language", "Name", "NCName", "ID", "token"}
STRINGLIKE = {"string", "normalizedString", "anySimpleType", "anyType"}


def q(tag: str) -> str:
    return f"{{{XS}}}{tag}"


def xp_str(s: str) -> str:
    return "'" + s.replace("'", "''") + "'"


class Schema:
    def __init__(self, entry: Path):
        self.ctypes: dict[tuple, etree._Element] = {}
        self.stypes: dict[tuple, etree._Element] = {}
        self.groups: dict[tuple, etree._Element] = {}
        self.elements: dict[tuple, etree._Element] = {}
        self.attributes: dict[tuple, etree._Element] = {}
        self.qualified: dict[str, bool] = {}
        self.roots: list[etree._Element] = []
        self.constraints: list[etree._Element] = []
        self._seen: set[Path] = set()
        self._load(entry)

    def _load(self, path: Path) -> None:
        path = path.resolve()
        if path in self._seen:
            return
        self._seen.add(path)
        root = etree.parse(str(path)).getroot()
        tns = root.get("targetNamespace", "")
        self.qualified[tns] = root.get("elementFormDefault") == "qualified"
        for node in root:
            if not isinstance(node.tag, str):
                continue
            kind, name = etree.QName(node).localname, node.get("name")
            if kind in ("include", "import") and node.get("schemaLocation"):
                self._load(path.parent / node.get("schemaLocation"))
            elif kind == "complexType":
                self.ctypes[(tns, name)] = node
            elif kind == "simpleType":
                self.stypes[(tns, name)] = node
            elif kind == "group":
                self.groups[(tns, name)] = node
            elif kind == "element":
                node.set("_tns", tns)
                self.elements[(tns, name)] = node
            elif kind == "attribute":
                node.set("_tns", tns)
                self.attributes[(tns, name)] = node

    @staticmethod
    def tns(node: etree._Element) -> str:
        return node.getroottree().getroot().get("targetNamespace", "")

    @staticmethod
    def resolve(node: etree._Element, qname: str) -> tuple:
        if ":" in qname:
            pfx, local = qname.split(":", 1)
            return (node.nsmap.get(pfx, ""), local)
        return (node.nsmap.get(None, Schema.tns(node)), qname)


class Elem:
    """One allowed child element in a content model."""

    def __init__(self, ns, name, lo, hi, type_node, type_ref, decl, rank):
        self.ns, self.name, self.lo, self.hi, self.type_node, self.type_ref, self.decl, self.rank = ns, name, lo, hi, type_node, type_ref, decl, rank

    @property
    def qn(self) -> str:
        return f"{PREFIX.get(self.ns, 'netex')}:{self.name}"


class Model:
    def __init__(self):
        self.elems: dict[tuple, Elem] = {}
        self.choices: list[tuple[list[list[tuple]], int, int]] = []   # (alternatives as lists of element keys, min, max)
        self.ordered = True
        self.attrs: dict[str, dict] = {}
        self.simple: tuple | etree._Element | None = None              # simple content: type ref or inline simpleType
        self.mixed = False
        self.regex: str | None = ""                                      # content model as a regex over "Name " tokens; None = not expressible


class Generator:
    def __init__(self, schema: Schema):
        self.s = schema
        self.models: dict[int, Model] = {}
        self.type_name: dict[int, str] = {}

    # ---- content models ------------------------------------------------------------------------
    def model(self, ctype: etree._Element) -> Model:
        key = id(ctype)
        if key in self.models:
            return self.models[key]
        m = self.models[key] = Model()
        self.type_name[key] = ctype.get("name") or "anoniem"
        m.mixed = ctype.get("mixed") == "true"
        self._fill(ctype, m)
        m.regex = self.type_regex(ctype)
        return m

    @staticmethod
    def _occurs(rx: str, p: etree._Element) -> str:
        lo = int(p.get("minOccurs", "1"))
        hi = None if p.get("maxOccurs") == "unbounded" else int(p.get("maxOccurs", "1"))
        if (lo, hi) == (1, 1):
            return rx
        suffix = {(0, 1): "?", (0, None): "*", (1, None): "+"}.get((lo, hi)) or (f"{{{lo},}}" if hi is None else f"{{{lo},{hi}}}")
        return f"(?:{rx}){suffix}"

    def particle_regex(self, p: etree._Element) -> str | None:
        kind = etree.QName(p).localname
        if kind == "element":
            name = p.get("name") or Schema.resolve(p, p.get("ref"))[1]
            return self._occurs(re.escape(name) + " ", p)
        if kind == "group" and p.get("ref"):
            g = self.s.groups[Schema.resolve(p, p.get("ref"))]
            inner = [self.particle_regex(ch) for ch in g if isinstance(ch.tag, str) and etree.QName(ch).localname in ("sequence", "choice", "all")]
            return None if None in inner else self._occurs("".join(inner), p)
        if kind in ("sequence", "choice"):
            parts = [self.particle_regex(ch) for ch in p if isinstance(ch.tag, str) and etree.QName(ch).localname in ("element", "sequence", "choice", "group", "all")]
            if None in parts:
                return None
            body = "".join(parts) if kind == "sequence" else "(?:" + "|".join(parts) + ")"
            return self._occurs(body, p)
        return None     # xsd:all, xsd:any: no order to check

    def type_regex(self, node: etree._Element) -> str | None:
        rx = ""
        for ch in node:
            if not isinstance(ch.tag, str):
                continue
            kind = etree.QName(ch).localname
            if kind == "complexContent":
                for der in ch:
                    if not isinstance(der.tag, str) or etree.QName(der).localname not in ("extension", "restriction"):
                        continue
                    base = Schema.resolve(der, der.get("base"))
                    head = ""
                    if etree.QName(der).localname == "extension" and base in self.s.ctypes:
                        head = self.model(self.s.ctypes[base]).regex
                    tail = self.type_regex(der)
                    if head is None or tail is None:
                        return None
                    rx += head + tail
            elif kind in ("sequence", "choice", "group", "all"):
                part = self.particle_regex(ch)
                if part is None:
                    return None
                rx += part
        return rx

    def _fill(self, node: etree._Element, m: Model) -> None:
        for ch in node:
            if not isinstance(ch.tag, str):
                continue
            kind = etree.QName(ch).localname
            if kind in ("complexContent", "simpleContent"):
                for der in ch:
                    if not isinstance(der.tag, str) or etree.QName(der).localname not in ("extension", "restriction"):
                        continue
                    base = Schema.resolve(der, der.get("base"))
                    if base in self.s.ctypes:
                        bm = self.model(self.s.ctypes[base])
                        if etree.QName(der).localname == "extension" or kind == "simpleContent":
                            m.elems.update(bm.elems)
                            m.choices += bm.choices
                            m.ordered = m.ordered and bm.ordered
                            m.simple = bm.simple
                        m.attrs.update({k: dict(v) for k, v in bm.attrs.items()})
                    elif kind == "simpleContent":
                        m.simple = base
                    self._fill(der, m)
            elif kind in ("sequence", "choice", "group", "all"):
                self._particle(ch, m, 1, 1, False)
            elif kind == "attribute":
                self._attr(ch, m)
            elif kind == "anyAttribute":
                m.attrs["*"] = {}

    def _attr(self, a: etree._Element, m: Model) -> None:
        if a.get("ref"):
            ref = Schema.resolve(a, a.get("ref"))
            decl = self.s.attributes.get(ref)
            name = f"{PREFIX.get(ref[0], 'netex')}:{ref[1]}" if ref[0] else ref[1]
            info = {"use": a.get("use", "optional"), "fixed": a.get("fixed") or (decl.get("fixed") if decl is not None else None),
                    "type": Schema.resolve(decl, decl.get("type")) if decl is not None and decl.get("type") else None, "inline": None}
        else:
            name = a.get("name")
            inline = a.find(q("simpleType"))
            info = {"use": a.get("use", "optional"), "fixed": a.get("fixed"),
                    "type": Schema.resolve(a, a.get("type")) if a.get("type") else None, "inline": inline}
        if info["use"] == "prohibited":
            m.attrs.pop(name, None)
        else:
            m.attrs[name] = info

    def _particle(self, p: etree._Element, m: Model, lo: int, hi: int, in_choice: bool) -> list[tuple]:
        """Add the elements of particle `p` to the model; returns the keys of its leaf elements."""
        kind = etree.QName(p).localname
        plo = int(p.get("minOccurs", "1"))
        phi = UNBOUNDED if p.get("maxOccurs") == "unbounded" else int(p.get("maxOccurs", "1"))
        if kind == "element":
            if p.get("ref"):
                ref = Schema.resolve(p, p.get("ref"))
                decl = self.s.elements[ref]
                ns, name = ref
            else:
                decl, name = p, p.get("name")
                ns = Schema.tns(p) if self.s.qualified.get(Schema.tns(p), True) else ""
            tnode, tref = decl.find(q("complexType")), None
            if tnode is None:
                tnode = decl.find(q("simpleType"))
            if tnode is None and decl.get("type"):
                tref = Schema.resolve(decl, decl.get("type"))
            k = (ns, name)
            elo, ehi = (0 if in_choice else lo * plo), (UNBOUNDED if UNBOUNDED in (hi, phi) else hi * phi)
            if k in m.elems:      # the same element twice in one model: add up
                e = m.elems[k]
                e.lo, e.hi = e.lo + elo, min(UNBOUNDED, e.hi + ehi)
                m.ordered = False
            else:
                m.elems[k] = Elem(ns, name, elo, ehi, tnode, tref, decl, len(m.elems))
            return [k]
        if kind == "group" and p.get("ref"):
            g = self.s.groups[Schema.resolve(p, p.get("ref"))]
            leaves = []
            for ch in g:
                if isinstance(ch.tag, str) and etree.QName(ch).localname in ("sequence", "choice", "all"):
                    leaves += self._particle(ch, m, lo * plo, UNBOUNDED if UNBOUNDED in (hi, phi) else hi * phi, in_choice or plo == 0)
            return leaves
        if kind in ("sequence", "all", "choice"):
            nlo, nhi = lo * plo, (UNBOUNDED if UNBOUNDED in (hi, phi) else hi * phi)
            if nhi > 1 or kind == "all":
                m.ordered = False
            leaves, alts = [], []
            for ch in p:
                if isinstance(ch.tag, str) and etree.QName(ch).localname in ("element", "sequence", "choice", "group", "all"):
                    got = self._particle(ch, m, nlo, nhi, in_choice or kind == "choice" or plo == 0)
                    leaves += got
                    alts.append(got)
            if kind == "choice" and not in_choice and alts:
                m.choices.append((alts, nlo, nhi))
            return leaves
        return []

    # ---- simple types --------------------------------------------------------------------------
    def simple_checks(self, ref: tuple | etree._Element | None, value: str, what: str) -> list[tuple[str, str]]:
        """XPath tests (test, message) for a simple type applied to the XPath expression `value`."""
        out: list[tuple[str, str]] = []
        seen = set()
        norm = f"normalize-space({value})"
        while ref is not None:
            if isinstance(ref, tuple):
                if ref[0] == XS:
                    b = ref[1]
                    if b in CASTABLE:
                        out.append((f"{norm} castable as xs:{b}", f"{what} moet van het type xs:{b} zijn (gevonden: '<sch:value-of select=\"{value}\"/>')"))
                    break
                node = self.s.stypes.get(ref)
                if node is None or ref in seen:
                    break
                seen.add(ref)
            else:
                node = ref
            lst, uni, res = node.find(q("list")), node.find(q("union")), node.find(q("restriction"))
            if lst is not None:
                item = lst.find(q("simpleType"))
                item = item if item is not None else Schema.resolve(lst, lst.get("itemType"))
                for test, msg in self.simple_checks(item, "$t", what):
                    out.append((f"every $t in tokenize({norm}, ' ')[.] satisfies ({test})", msg.replace(what, f"elke waarde in {what}").replace('select="$t"', f'select="{value}"')))
                break
            if uni is not None or res is None:
                break
            enums = [e.get("value") for e in res.findall(q("enumeration"))]
            if enums:
                out.append((f"{norm} = ({', '.join(xp_str(e) for e in enums)})",
                            f"{what} heeft een waarde die niet is toegestaan: '<sch:value-of select=\"{value}\"/>' (toegestaan: {', '.join(enums[:12])}{' ...' if len(enums) > 12 else ''})"))
            pats = [e.get("value") for e in res.findall(q("pattern"))]
            if pats:
                out.append((" or ".join(f"matches({value}, {xp_str('^(?:' + p + ')$')})" for p in pats), f"{what} voldoet niet aan het patroon {' | '.join(pats)} (gevonden: '<sch:value-of select=\"{value}\"/>')"))
            for facet, op in (("maxLength", "<="), ("minLength", ">="), ("length", "=")):
                f = res.find(q(facet))
                if f is not None:
                    out.append((f"string-length({value}) {op} {f.get('value')}", f"{what}: lengte moet {op} {f.get('value')} zijn"))
            for facet, op in (("minInclusive", ">="), ("maxInclusive", "<="), ("minExclusive", ">"), ("maxExclusive", "<")):
                f = res.find(q(facet))
                if f is not None:
                    out.append((f"not({norm} castable as xs:decimal) or number({value}) {op} {f.get('value')}", f"{what} moet {op} {f.get('value')} zijn"))
            inline = res.find(q("simpleType"))
            ref = inline if inline is not None else (Schema.resolve(res, res.get("base")) if res.get("base") else None)
        return out

    # ---- walking the element tree --------------------------------------------------------------
    def walk(self, root: etree._Element):
        """All element occurrences reachable from the root: (type key, element qname, parent type key)."""
        tkey_of = {}

        def tkey(e: Elem):
            if e.type_node is not None:
                return ("node", id(e.type_node))
            if e.type_ref in self.s.ctypes:
                return ("node", id(self.s.ctypes[e.type_ref]))
            return ("simple", e.type_ref, e.decl.get("fixed"), e.decl.get("default"))

        rootelem = Elem(Schema.tns(root), root.get("name"), 1, 1, root.find(q("complexType")),
                        Schema.resolve(root, root.get("type")) if root.get("type") else None, root, 0)
        occ = defaultdict(set)          # type key -> {(parent type key, qname)}
        info = {}                       # type key -> a representative Elem
        todo = [(rootelem, None)]
        while todo:
            e, parent = todo.pop()
            k = tkey(e)
            fresh = k not in info
            info.setdefault(k, e)
            occ[k].add((parent, e.qn))
            if fresh and k[0] == "node":
                node = e.type_node if e.type_node is not None else self.s.ctypes[e.type_ref]
                if etree.QName(node).localname == "complexType":
                    for ch in self.model(node).elems.values():
                        todo.append((ch, k))
        return occ, info

    def contexts(self, occ) -> dict:
        """Per type the shortest path patterns (as tuples of qnames, '/' = document root) that select only that type."""
        def paths(k, depth):
            out = set()
            for parent, qn in occ[k]:
                if parent is None:
                    out.add(("/", qn))
                elif depth == 1:
                    out.add((qn,))
                else:
                    out |= {p + (qn,) for p in paths(parent, depth - 1)}
            return out

        by_name = defaultdict(set)
        for k, where in occ.items():
            for _, qn in where:
                by_name[qn].add(k)
        ctx = defaultdict(set)
        for qn, keys in by_name.items():
            for depth in range(1, 9):
                seen, clash = {}, False
                for k in keys:
                    for p in paths(k, depth):
                        if p[-1] != qn:
                            continue
                        if seen.setdefault(p, k) != k:
                            clash = True
                if not clash:
                    break
            else:
                print(f"waarschuwing: {qn} is niet eenduidig te typeren op pad-diepte 8", file=sys.stderr)
            for p, k in seen.items():
                ctx[k].add(p)
        return ctx

    # ---- output --------------------------------------------------------------------------------
    def rules(self, root: etree._Element) -> list[tuple[int, str, str, list[tuple[str, str, str]]]]:
        occ, info = self.walk(root)
        ctx = self.contexts(occ)
        out = []
        for k, e in info.items():
            asserts: list[tuple[str, str, str]] = []     # (id suffix, test, message)
            el = "<sch:name/>"
            if k[0] == "node":
                node = e.type_node if e.type_node is not None else self.s.ctypes[e.type_ref]
                tname = node.get("name") or e.name
                if etree.QName(node).localname == "simpleType":
                    asserts.append(("leeg", "empty(*)", f"{el} mag geen onderliggende elementen bevatten"))
                    asserts.append(("attr", "empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])",
                                f"{el} mag geen attributen hebben (gevonden: <sch:value-of select=\"name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])\"/>)"))
                    asserts += [("waarde", t, m) for t, m in self.simple_checks(node, ".", el)]
                else:
                    asserts += self.complex_asserts(self.model(node), el)
            else:
                tname = k[1][1] if k[1] else e.name
                asserts.append(("leeg", "empty(*)", f"{el} mag geen onderliggende elementen bevatten"))
                asserts.append(("attr", "empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])",
                                f"{el} mag geen attributen hebben (gevonden: <sch:value-of select=\"name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])\"/>)"))
                asserts += [("waarde", t, m) for t, m in self.simple_checks(k[1], ".", el)]
            if e.decl.get("fixed") is not None or e.decl.get("default") is not None:
                # an empty element takes its fixed or default value, so it is valid
                asserts = [(s, f"string(.) = '' or ({test})" if s == "waarde" else test, msg) for s, test, msg in asserts]
            if e.decl.get("fixed") is not None:
                asserts.append(("vast", f"string(.) = '' or normalize-space(.) = {xp_str(e.decl.get('fixed'))}", f"{el} moet de vaste waarde '{e.decl.get('fixed')}' hebben (gevonden: '<sch:value-of select=\".\"/>')"))
            for p in sorted(ctx[k]):
                pattern = ("/" + "/".join(p[1:])) if p[0] == "/" else "/".join(p)
                out.append((len(p), pattern, tname, asserts))
        out.sort(key=lambda r: (-r[0], r[1]))
        return out

    def complex_asserts(self, m: Model, el: str) -> list[tuple[str, str, str]]:
        a: list[tuple[str, str, str]] = []
        names = [e.qn for e in m.elems.values()]
        if m.simple is not None:
            a.append(("leeg", "empty(*)", f"{el} mag geen onderliggende elementen bevatten"))
            a += [("waarde", t, msg) for t, msg in self.simple_checks(m.simple, ".", el)]
        else:
            other = "*[not(" + " or ".join(f"self::{n}" for n in names) + ")]" if names else "*"
            # an element outside the NL profile is no error (the CEN XSD decides whether it is allowed at all): users of the profile ignore it
            a.append(("kind", f"empty({other})", f"{el} bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: "
                      f"<sch:value-of select=\"string-join(distinct-values({other}/name()), ', ')\"/>"))
            if not m.mixed:
                a.append(("tekst", "empty(text()[normalize-space()])", f"{el} mag geen tekst bevatten"))
        for e in m.elems.values():
            if e.lo >= 1:
                a.append((f"min.{e.name}", f"count({e.qn}) >= {e.lo}" if e.lo > 1 else f"exists({e.qn})", f"{el} mist het verplichte element {e.name}"))
            if e.hi < UNBOUNDED:
                a.append((f"max.{e.name}", f"count({e.qn}) <= {e.hi}", f"{el} bevat element {e.name} vaker dan toegestaan ({e.hi}x)"))
        for alts, lo, hi in m.choices:
            leaves = [m.elems[k].qn for alt in alts for k in alt]
            firsts = [m.elems[alt[0]].qn for alt in alts if alt]
            label = " | ".join(n.split(":")[1] for n in firsts)
            if lo >= 1:
                a.append(("keuze.min", f"exists({' | '.join(leaves)})", f"{el} moet een van de volgende elementen bevatten: {label}"))
            if hi == 1 and len(alts) > 1:
                present = " + ".join(f"(if ({' | '.join(m.elems[k].qn for k in alt)}) then 1 else 0)" for alt in alts if alt)
                a.append(("keuze.max", f"({present}) <= 1", f"{el} mag maar een van de volgende alternatieven bevatten: {label}"))
        if m.regex is not None and m.simple is None:
            known = "*[" + " or ".join(f"self::{n}" for n in names) + "]" if names else "*"      # elements outside the profile do not count
            seq = f"string-join(for $c in {known} return concat(local-name($c), ' '), '')"
            a.append(("model", f"matches({seq}, {xp_str('^(?:' + m.regex + ')$')})",
                      f"de elementen van {el} staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select=\"{seq}\"/>)"))
        if "*" not in m.attrs:
            allowed = ", ".join(xp_str(n.split(":")[-1]) for n in m.attrs) or "''"
            extra = f"@*[not(local-name() = ({allowed})) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))]"
            a.append(("attr", f"empty({extra})", f"{el} heeft een attribuut dat hier niet is toegestaan: <sch:value-of select=\"name({extra}[1])\"/>"))
        for name, at in m.attrs.items():
            if name == "*":
                continue
            what = f"attribuut {name} van {el}"
            if at["use"] == "required":
                a.append((f"attr.{name}", f"exists(@{name})", f"{el} mist het verplichte attribuut {name}"))
            if at["fixed"] is not None and name == "versionRef" and at["fixed"] == "9.4.0":
                # The 9.4.1 draft XSD asks for versionRef on TypeOfFrameRef but still fixes the value 9.4.0, while the main
                # document 9.4.1.2 says versionRef="9.4.1": an error in the XSD (on the list for DOVA, 2026-11-29). Both pass.
                a.append((f"attr.{name}.vast", f"empty(@{name}) or @{name} = ('9.4.0', '9.4.1')",
                          f"{what} moet '9.4.1' zijn (hoofddocument 9.4.1.2) of '9.4.0' (het concept-XSD)"))
            elif at["fixed"] is not None:
                a.append((f"attr.{name}.vast", f"empty(@{name}) or @{name} = {xp_str(at['fixed'])}", f"{what} moet de vaste waarde '{at['fixed']}' hebben"))
            for t, msg in self.simple_checks(at["inline"] if at["inline"] is not None else at["type"], f"@{name}", what):
                a.append((f"attr.{name}.waarde", f"empty(@{name}) or ({t})", msg))
        return a


SEL_STEP = re.compile(r"^(?:\.//)?(.*)$")


def identity_constraints(schema: Schema, root: etree._Element) -> tuple[list[str], list[str]]:
    """xsl:key declarations and patterns for the key / unique / keyref constraints of the root element."""
    def pfx(path: str) -> str:      # the constraint XPaths already carry the netex prefix
        return path

    keys, patterns, known = [], [], {}
    cons = [c for c in root if isinstance(c.tag, str) and etree.QName(c).localname in ("key", "unique", "keyref")]
    for c in cons:
        kind, name = etree.QName(c).localname, c.get("name")
        sel = c.find(q("selector")).get("xpath")
        fields = [f.get("xpath") for f in c.findall(q("field"))]
        match = " | ".join(pfx(SEL_STEP.match(part.strip()).group(1)) for part in sel.split("|"))
        use = "string-join((" + ", ".join(f"string({pfx(f)})" for f in fields) + "), '|')"
        has_all = " and ".join(f"exists({pfx(f)})" for f in fields)
        kid = re.sub(r"\W", "_", name)
        if kind in ("key", "unique"):
            known[name] = kid
            keys.append(f'  <xsl:key name="{kid}" match="{match}" use="{use}"/>')
            asserts = [f'      <sch:assert id="XSD.{kind}.{kid}" diagnostics="opl.uniek" test="not({has_all}) or count(key(\'{kid}\', {use})) = 1">{name}: <sch:name/> met ({", ".join(fields)}) = (<sch:value-of select="{use}"/>) komt meer dan eens voor</sch:assert>']
            if kind == "key":
                asserts.append(f'      <sch:assert id="XSD.key.{kid}.velden" diagnostics="opl.velden" test="{has_all}">{name}: <sch:name/> mist een sleutelveld ({", ".join(fields)})</sch:assert>')
            patterns.append(f'  <sch:pattern id="XSD.{kind}.{kid}">\n    <sch:rule context="{match}">\n' + "\n".join(asserts) + "\n    </sch:rule>\n  </sch:pattern>")
    for c in cons:
        if etree.QName(c).localname != "keyref":
            continue
        name, refer = c.get("name"), c.get("refer").split(":")[-1]
        if refer not in known:
            print(f"waarschuwing: keyref {name} verwijst naar onbekende key {refer}", file=sys.stderr)
            continue
        sel = c.find(q("selector")).get("xpath")
        fields = [f.get("xpath") for f in c.findall(q("field"))]
        match = " | ".join(pfx(SEL_STEP.match(part.strip()).group(1)) for part in sel.split("|"))
        use = "string-join((" + ", ".join(f"string({pfx(f)})" for f in fields) + "), '|')"
        has_all = " and ".join(f"exists({pfx(f)})" for f in fields)
        kid = re.sub(r"\W", "_", name)
        ref = f"string({pfx(fields[0])})"
        found = (f"exists(key(\'{known[refer]}\', {use})) or exists(key(\'{known[refer]}\', {use}, $centraal)) or exists(key(\'centraal_id\', {ref}, $centraal))")
        with_nl = f"exists(key(\'centraal_id\', concat(\'NL:\', {ref}), $centraal))"      # the old spelling without the country code
        patterns.append(f'  <sch:pattern id="XSD.keyref.{kid}">\n    <sch:rule context="{match}">\n'
                        f'      <sch:assert id="XSD.keyref.{kid}" diagnostics="opl.keyref" test="not({has_all}) or {found} or {with_nl}">{name}: <sch:name/> verwijst naar ({", ".join(fields)}) = (<sch:value-of select="{use}"/>), maar dat element bestaat niet in het bestand en niet in de centrale lijsten (BISON, DOVA, CHB)</sch:assert>\n'
                        f'      <sch:assert id="XSD.keyref.{kid}.land" role="WARNING" diagnostics="opl.keyref.land" test="not({has_all}) or {found} or not({with_nl})">{name}: <sch:name/> verwijst naar <sch:value-of select="{ref}"/> zonder landcode; in de centrale lijsten heet dit object NL:<sch:value-of select="{ref}"/></sch:assert>\n'
                        f'    </sch:rule>\n  </sch:pattern>')
    return keys, patterns


CATEGORIES = {      # file name -> what it checks
    "structuur": "welke elementen waar mogen staan: toegestaan, verplicht, aantal, volgorde, keuzes",
    "attributen": "attributen: toegestaan, verplicht, vaste waarde en waardetype",
    "waarden": "waarden van elementen: enumeraties, patronen, lengtes, datatypen, vaste waarden",
    "sleutels": "xsl:key-declaraties voor de regels in uniek.sch en verwijzingen.sch",
    "uniek": "identiteit: sleutels (key, unique) komen maar een keer voor en zijn volledig",
    "verwijzingen": "verwijzingen (keyref) bestaan in het bestand of in de centrale lijsten",
}
HEAD = '<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" queryBinding="xslt2">'


HINTS = {
    "kind": "Geen actie nodig. Wil je een bestand dat precies het NL-profiel volgt, laat het element dan weg uit de export.",
    "model": "Zet de elementen in de volgorde van het NL-profiel (zie de tabel van dit object in de specificatie) en controleer of er geen verplicht element ontbreekt of te vaak voorkomt.",
    "min": "Voeg het genoemde element toe aan dit object, op de plek die het profiel voorschrijft.",
    "max": "Laat van het genoemde element alleen het toegestane aantal staan.",
    "keuze.min": "Voeg een van de genoemde elementen toe.",
    "keuze.max": "Kies een van de genoemde alternatieven en verwijder de andere.",
    "leeg": "Dit element mag alleen een waarde bevatten. Verwijder de onderliggende elementen.",
    "tekst": "Verwijder de losse tekst. Dit element mag alleen onderliggende elementen bevatten.",
    "vast": "Vul de genoemde vaste waarde in of laat het element leeg.",
    "waarde": "Vul een waarde in die past bij het genoemde type of in de genoemde lijst staat. Let op hoofdletters en het formaat van datum, tijd en duur.",
    "attr": "Verwijder het attribuut, of schrijf de naam zoals het profiel hem kent (let op hoofdletters).",
    "attr.verplicht": "Voeg het genoemde attribuut toe aan dit element.",
    "attr.vast": "Geef het attribuut de genoemde vaste waarde of laat het weg.",
    "attr.waarde": "Geef het attribuut een waarde die past bij het genoemde type of in de genoemde lijst staat.",
    "uniek": "Geef elk object een eigen combinatie van id en version, of verwijder de dubbele definitie.",
    "velden": "Vul de genoemde sleutelvelden (meestal id en version) in bij dit object.",
    "keyref": "Controleer de schrijfwijze van ref en version. Hoort het doel in dit bestand, neem dat object dan op. Hoort het in een centrale lijst (BISON, DOVA, CHB), gebruik dan precies het id uit die lijst.",
    "keyref.land": "Zet NL: voor de ref.",
    "root": "Lever een NeTEx-bestand met PublicationDelivery als hoofdelement.",
}


def hint_of(suffix: str) -> str:
    if suffix.startswith(("min.", "max.")):
        return suffix[:3]
    if suffix.startswith("attr."):
        return "attr.vast" if suffix.endswith(".vast") else "attr.waarde" if suffix.endswith(".waarde") else "attr.verplicht"
    return suffix


def category(suffix: str) -> str:
    if suffix.startswith("attr"):
        return "attributen"
    if suffix in ("waarde", "vast"):
        return "waarden"
    return "structuur"


def collect(xsd: Path) -> dict[str, list]:
    """All checks of one version of the NL XSD, per category, each as a hashable item."""
    schema = Schema(xsd)
    root = schema.elements[(NETEX, "PublicationDelivery")]
    esc = lambda s: s.replace("&", "&amp;").replace("<", "&lt;").replace('"', "&quot;")
    items: dict[str, list] = {c: [] for c in CATEGORIES}
    for depth, pattern, tname, asserts in Generator(schema).rules(root):
        for suffix, test, msg in asserts:
            line = f'<sch:assert id="XSD.{tname}.{suffix}"{' role="INFO"' if suffix == "kind" else ""} diagnostics="opl.{hint_of(suffix)}" test="{esc(test)}">{re.sub(r"<(?!/?sch:)", "&lt;", msg.replace("&", "&amp;"))}</sch:assert>'
            items[category(suffix)].append((depth, pattern, line))
    items["structuur"].append((1, "/*[not(self::netex:PublicationDelivery)]", '<sch:assert id="XSD.root" diagnostics="opl.root" test="false()">het hoofdelement moet PublicationDelivery (NeTEx) zijn, niet <sch:name/></sch:assert>'))
    keys, id_patterns = identity_constraints(schema, root)
    items["sleutels"] = [k.strip() for k in keys]
    for pat in id_patterns:
        items["verwijzingen" if 'id="XSD.keyref.' in pat.split("\n", 1)[0] else "uniek"].append(pat)
    return items


def write_part(path: Path, cat: str, items: list, scope: str, source: str) -> int:
    """One category file: a schema that only holds patterns (or keys); it is pulled in with sch:extends."""
    lines = ['<?xml version="1.0" encoding="UTF-8"?>',
             f"<!-- GEGENEREERD door schematron/tools/xsd2sch.py uit {source}: niet met de hand wijzigen.",
             f"     {cat}: {CATEGORIES[cat]}.", f"     Bereik: {scope}. Geen zelfstandig schema: gebruik schematron/nl-<versie>.sch. -->", HEAD]
    if cat == "sleutels":
        lines += [f"  {k}" for k in items]
    elif cat in ("uniek", "verwijzingen"):
        lines += items
    else:
        by_ctx: dict[tuple, list] = {}
        for depth, pattern, line in items:
            by_ctx.setdefault((-depth, pattern), []).append(line)
        lines.append(f'  <sch:pattern id="XSD.{cat}.{re.sub(chr(92) + "W", "_", scope.split()[0])}">')
        for (_, pattern), asserts in sorted(by_ctx.items()):       # longest context first: the most specific rule wins
            lines.append(f'    <sch:rule context="{pattern}">')
            lines += [f"      {a}" for a in asserts]
            lines.append("    </sch:rule>")
        lines.append("  </sch:pattern>")
    lines += ["</sch:schema>", ""]
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text("\n".join(lines), encoding="utf-8")
    return len(items)


def main() -> None:
    """xsd2sch.py <schematron dir> <version>=<netex-nl-met-constraints.xsd> ...

    Writes generated/gemeenschappelijk/<categorie>.sch (checks that are identical in every version given),
    generated/<version>/<categorie>.sch (the rest) and the entry schema nl-<version>.sch per version."""
    base = Path(sys.argv[1])
    versions = dict(a.split("=", 1) for a in sys.argv[2:])
    per = {v: collect(Path(x)) for v, x in versions.items()}
    gen = base / "generated"
    for old in gen.glob("**/*.sch"):
        old.unlink()
    summary = []
    for cat in CATEGORIES:
        common = set.intersection(*(set(per[v][cat]) for v in per)) if len(per) > 1 else set()
        n = write_part(gen / "gemeenschappelijk" / f"{cat}.sch", cat, [i for i in per[next(iter(per))][cat] if i in common],
                       "alle versies (" + ", ".join(per) + ")", "de NL XSD's " + ", ".join(per)) if common else 0
        row = [f"{cat:13s} gemeenschappelijk {n:5d}"]
        for v in per:
            own = [i for i in per[v][cat] if i not in common]
            if own:
                write_part(gen / v / f"{cat}.sch", cat, own, f"{v} (alleen wat afwijkt van de gemeenschappelijke regels)", f"de NL XSD {v}")
            row.append(f"{v} {len(own):4d}")
        summary.append(" | ".join(row))
    for v in per:
        # the keys first: SchXslt only takes over xsl:key declarations that come before the first pattern
        order = ["sleutels"] + [c for c in CATEGORIES if c != "sleutels"]
        parts = [f"generated/{d}/{c}.sch" for c in order for d in ("gemeenschappelijk", v) if (gen / d / f"{c}.sch").exists()]
        # hand-written rules: regels/gemeenschappelijk/ for every version, regels/<version>/ for this one.
        # _*.sch = keys and variables (a schema, pulled in before the first pattern), the others hold one pattern each.
        own = [f for d in ("gemeenschappelijk", v) for f in sorted((base / "regels" / d).glob("*.sch"))]
        hints = gen / "gemeenschappelijk" / "oplossingen.sch"
        hints.write_text("\n".join(['<?xml version="1.0" encoding="UTF-8"?>', "<!-- GEGENEREERD door schematron/tools/xsd2sch.py: de oplossing per soort melding uit de NL XSD. -->", HEAD,
                                    "  <sch:diagnostics>", *[f'    <sch:diagnostic id="opl.{k}">{v}</sch:diagnostic>' for k, v in HINTS.items()], "  </sch:diagnostics>", "</sch:schema>", ""]), encoding="utf-8")
        basis = [f'  <sch:extends href="{f.relative_to(base).as_posix()}"/>' for f in own if f.name.startswith("_")]
        rules = [f'  <sch:include href="{f.relative_to(base).as_posix()}"/>' for f in own if not f.name.startswith("_")]
        lines = ['<?xml version="1.0" encoding="UTF-8"?>',
                 f"<!-- GEGENEREERD door schematron/tools/xsd2sch.py: alle regels voor het NeTEx NL-profiel {v}.",
                 "     generated/ = afgeleid uit de NL XSD, regels/ = handgeschreven bedrijfsregels.",
                 "     In beide geldt gemeenschappelijk/ voor alle versies en bevat de versiemap wat alleen voor die versie geldt. -->",
                 HEAD, f"  <sch:title>NeTEx NL-profiel {v}</sch:title>",
                 f'  <sch:ns prefix="netex" uri="{NETEX}"/>', f'  <sch:ns prefix="gml" uri="{GML}"/>',
                 '  <sch:ns prefix="xs" uri="http://www.w3.org/2001/XMLSchema"/>',
                 "  <!-- centrale objecten (BISON, DOVA, CHB): schematron/tools/fetch_central.py maakt dit bestand -->",
                 """  <sch:let name="centraal" value="doc('centraal/centraal.xml')"/>""",
                 '  <xsl:key name="centraal_id" match="netex:*[@id]" use="@id"/>',
                 f'  <sch:extends href="{parts[0]}"/>', '  <sch:extends href="generated/gemeenschappelijk/oplossingen.sch"/>', *basis,
                 "  <!-- regels uit de NL XSD -->", *[f'  <sch:extends href="{p}"/>' for p in parts[1:]],
                 "  <!-- handgeschreven regels (bedrijfsregels) -->", *rules, "</sch:schema>", ""]
        (base / f"nl-{v}.sch").write_text("\n".join(lines), encoding="utf-8")
    print("\n".join(summary), file=sys.stderr)


if __name__ == "__main__":
    main()
