"""Makes information rules for everything the CEN NeTEx XSD marks as deprecated.

The CEN schema has no machine-readable flag for this: it says so in the documentation of an element, attribute, type or
enumeration value ("DEPRECATED - use privateCodes. -v2.0"), or only with "-v2.0" at the end (every `order` attribute).
This tool reads those notes and writes one Schematron pattern with one rule per deprecated item; each rule gives at most
one message per file. The NL profile XSD carries no such notes, so the CEN schema is the only source.

    cen_verouderd.py <CEN xsd dir> <versie van de NL-regels, e.g. 9.4.1-draft>

Writes schematron/regels/<versie>/cen-verouderd.sch and cen-verouderd-oplossingen.sch. Run xsd2sch.py afterwards.
"""
from __future__ import annotations

import re
import sys
from collections import defaultdict
from pathlib import Path

from lxml import etree

XS = "{http://www.w3.org/2001/XMLSchema}"
HERE = Path(__file__).resolve().parent.parent
# The note mentions the word but does not deprecate the item itself.
NOT_DEPRECATED = {("enumeration", "other"), ("complexType", "MultilingualString")}
DEPRECATED = re.compile(r"deprecat", re.I)
REMOVED = re.compile(r"(^|\s)-\s?v\d")          # "-v2.0" without the word: the item goes in that version


def local(name: str | None) -> str:
    return (name or "").split(":")[-1]


def doc_of(node) -> str:
    ann = node.find(XS + "annotation")
    if ann is None:
        return ""
    return re.sub(r"\s+", " ", " ".join(" ".join(d.itertext()) for d in ann.findall(XS + "documentation"))).strip()


def named_owner(node):
    """The nearest named group, type or element around a local declaration."""
    par = node.getparent()
    while par is not None:
        if par.tag in (XS + "complexType", XS + "group", XS + "simpleType", XS + "element") and par.get("name"):
            return etree.QName(par).localname, par.get("name")
        par = par.getparent()
    return None


class Schema:
    def __init__(self, root: Path):
        self.nodes = []
        for f in sorted(root.rglob("*.xsd")):
            if "netex" in f.name.lower():
                self.nodes.append(etree.parse(str(f)).getroot())
        self.elements_by_type = defaultdict(set)     # type name -> names of elements of that type
        self.decls_by_type = defaultdict(list)       # type name -> the element declarations of that type
        self.derived = defaultdict(set)              # type name -> types that extend or restrict it
        self.group_users = defaultdict(set)          # group name -> (kind, name) of the types and groups that use it
        self.simple_users = defaultdict(set)         # simple type -> simple types built on it (restriction, list, union)
        for root_node in self.nodes:
            for el in root_node.iter(XS + "element"):
                if el.get("name") and el.get("type"):
                    self.elements_by_type[local(el.get("type"))].add(el.get("name"))
                    self.decls_by_type[local(el.get("type"))].append(el)
            for t in root_node.iter(XS + "complexType", XS + "simpleType"):
                if not t.get("name"):
                    continue
                # only the type's own derivation, not that of anonymous types of elements inside it
                own = list(t) + [d for c in t if c.tag in (XS + "complexContent", XS + "simpleContent") for d in c]
                for d in own:
                    if d.tag in (XS + "extension", XS + "restriction") and d.get("base"):
                        (self.simple_users if t.tag == XS + "simpleType" else self.derived)[local(d.get("base"))].add(t.get("name"))
                    elif d.tag == XS + "list" and d.get("itemType"):
                        self.simple_users[local(d.get("itemType"))].add(t.get("name"))
                    elif d.tag == XS + "union":
                        for m in (d.get("memberTypes") or "").split():
                            self.simple_users[local(m)].add(t.get("name"))
            for g in root_node.iter(XS + "group"):
                if g.get("ref"):
                    owner = named_owner(g)
                    if owner:
                        self.group_users[local(g.get("ref"))].add(owner)

    def closure(self, start: set[str], graph: dict) -> set[str]:
        seen, todo = set(start), list(start)
        while todo:
            for nxt in graph.get(todo.pop(), ()):
                if nxt not in seen:
                    seen.add(nxt)
                    todo.append(nxt)
        return seen

    def parents_of(self, owner) -> set[str]:
        """The element names that can hold a local declaration of this owner."""
        kind, name = owner
        if kind == "element":
            return {name}
        types, elements = set(), set()
        if kind == "complexType":
            types.add(name)
        else:
            seen, todo = {name}, [name]
            while todo:
                for k, n in self.group_users.get(todo.pop(), ()):
                    if k == "group" and n not in seen:
                        seen.add(n)
                        todo.append(n)
                    elif k == "complexType":
                        types.add(n)
                    elif k == "element":
                        elements.add(n)
        for t in self.closure(types, self.derived):
            elements |= self.elements_by_type.get(t, set())
        return elements

    def findings(self):
        """(kind, name, parents or None, value or None, note): parents None = wherever the element stands."""
        out = {}

        def add(kind, name, parents, value, note):
            key = (kind, name, value)
            if key in out:
                old = out[key]
                parents = None if old[2] is None or parents is None else old[2] | parents
                note = old[4] if len(old[4]) >= len(note) else note
            out[key] = (kind, name, parents, value, note)

        for root_node in self.nodes:
            for node in root_node.iter(XS + "element", XS + "attribute", XS + "enumeration", XS + "complexType", XS + "group"):
                note = doc_of(node)
                kind = etree.QName(node).localname
                name = node.get("name") or local(node.get("ref")) or node.get("value")
                if (kind, name) in NOT_DEPRECATED or not name:
                    continue
                if kind == "attribute" and name == "order" and REMOVED.search(note):
                    add("attribute", "order", None, None, "The order attribute goes in NeTEx 2.0: the order in the file counts.")
                    continue
                if not DEPRECATED.search(note):
                    continue
                owner = named_owner(node)
                if kind == "element":
                    # the schema often names no replacement, but puts it next to the old element: FuelType -> FuelTypes (+v2.0)
                    plural = [sib.get("name") for sib in node.getparent() if sib.get("name") == name + "s"]
                    if plural:
                        note += f" [In the same place the schema has {plural[0]}.]"
                    add("element", name, self.parents_of(owner) if owner else None, None, note)
                elif kind == "complexType":
                    for t in self.closure({name}, self.derived):
                        for el in self.decls_by_type.get(t, ()):
                            inside = named_owner(el)
                            add("element", el.get("name"), self.parents_of(inside) if inside else None, None, note)
                elif kind == "group" and name.startswith("Deprecated") and node.get("name"):
                    for el in node.iter(XS + "element"):
                        child = el.get("name") or local(el.get("ref"))
                        if child:
                            add("element", child, self.parents_of(("group", name)), None, note)
                elif kind == "enumeration" and owner and owner[0] == "simpleType":
                    for t in self.closure({owner[1]}, self.simple_users):
                        for el in self.elements_by_type.get(t, ()):
                            add("value", el, None, name, note)
        return sorted(out.values(), key=lambda f: (f[0], f[1], f[3] or ""))


def esc(text: str) -> str:
    return text.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("{", "(").replace("}", ")")


def names(items) -> str:
    return "(" + ", ".join(f"'{n}'" for n in sorted(items)) + ")"


def main() -> None:
    cen, version = Path(sys.argv[1]), sys.argv[2]
    found = Schema(cen).findings()
    elements = [f for f in found if f[0] == "element" and f[2] != set()]
    values = [f for f in found if f[0] == "value"]
    prefix = "NL" + re.sub(r"\D", "", version)
    rules, hints = [], []
    for _, name, parents, _, note in elements:
        rid = f"CEN.verouderd.{name}"
        where = "" if parents is None else f"[local-name(..) = {names(parents)}]"
        rules.append(f'    <sch:let name="e.{name}" value="$elementen[local-name() = \'{name}\']{where}"/>\n'
                     f'    <sch:assert id="{rid}" diagnostics="{rid}" role="INFO" test="empty($e.{name})"><sch:value-of select="count($e.{name})"/> keer {name}'
                     f' (onder <sch:value-of select="string-join(distinct-values($e.{name}/local-name(..)), \', \')"/>): in de CEN XSD verouderd</sch:assert>')
        hints.append(f'    <sch:diagnostic id="{rid}">De CEN XSD zegt: {esc(note)}</sch:diagnostic>')
    by_element = defaultdict(list)
    for _, name, _, value, note in values:
        by_element[name].append((value, note))
    for name, vals in sorted(by_element.items()):
        rid = f"CEN.verouderd.waarde.{name}"
        rules.append(f'    <sch:let name="w.{name}" value="$waarden[local-name() = \'{name}\'][tokenize(normalize-space(.), \' \') = {names(v for v, _ in vals)}]"/>\n'
                     f'    <sch:assert id="{rid}" diagnostics="{rid}" role="INFO" test="empty($w.{name})"><sch:value-of select="count($w.{name})"/> keer {name} met een waarde'
                     f' die in de CEN XSD verouderd is: <sch:value-of select="string-join(distinct-values($w.{name}/normalize-space(.)), \', \')"/></sch:assert>')
        hints.append(f'    <sch:diagnostic id="{rid}">De CEN XSD zegt: {esc("; ".join(f"{v}: {n}" for v, n in sorted(vals)))}</sch:diagnostic>')
    if any(f[0] == "attribute" for f in found):
        rid = "CEN.verouderd.order"
        rules.append(f'    <sch:let name="order" value="//netex:*[@order]"/>\n'
                     f'    <sch:assert id="{rid}" diagnostics="{rid}" role="INFO" test="empty($order)"><sch:value-of select="count($order)"/> keer het attribuut order'
                     f' (op <sch:value-of select="string-join(distinct-values($order/local-name()), \', \')"/>): in de CEN XSD verouderd</sch:assert>')
        hints.append(f'    <sch:diagnostic id="{rid}">Laat het attribuut order weg: in NeTEx 2.0 telt de volgorde in het bestand. De CEN XSD markeert elk attribuut order met -v2.0.</sch:diagnostic>')
    head = ("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n"
            f"<!-- GEGENEREERD door schematron/tools/cen_verouderd.py uit de documentatie in de CEN XSD ({cen.parent.name}); niet met de hand wijzigen.\n"
            "     Wat de CEN XSD als verouderd (DEPRECATED, of -v2.0 bij het attribuut order) markeert. Altijd informatie: het bestand blijft\n"
            "     geldig. Per verouderd onderdeel hooguit één melding per bestand. De oplossing is de tekst uit de CEN XSD (Engels). -->\n")
    ns = 'xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"'
    pattern = (head + f'<sch:pattern id="{prefix}.cen-verouderd" {ns}>\n'
               '  <sch:rule context="/netex:PublicationDelivery">\n'
               f'    <sch:let name="elementen" value="//netex:*[local-name() = {names({f[1] for f in elements})}]"/>\n'
               f'    <sch:let name="waarden" value="//netex:*[local-name() = {names(by_element)}]"/>\n'
               + "\n".join(rules) + "\n  </sch:rule>\n</sch:pattern>\n")
    target = HERE / "regels" / version
    (target / "cen-verouderd.sch").write_text(pattern, encoding="utf-8")
    (target / "_oplossingen-cen-verouderd.sch").write_text(
        head + f'<sch:schema {ns.split(" ")[0]} queryBinding="xslt2">\n  <sch:diagnostics>\n' + "\n".join(hints) + "\n  </sch:diagnostics>\n</sch:schema>\n", encoding="utf-8")
    print(f"{len(elements)} elementen, {len(by_element)} elementen met verouderde waarden, attribuut order; {len(rules)} regels in {target}")


if __name__ == "__main__":
    main()
