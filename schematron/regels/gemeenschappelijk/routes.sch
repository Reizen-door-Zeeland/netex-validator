<?xml version="1.0" encoding="UTF-8"?>
<!-- routes en routepunten. Variabelen en sleutels staan in _basis.sch. -->
<sch:pattern id="NL.regels.routes" xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <sch:rule context="netex:Route">
    <sch:assert id="NL.route.lijn" diagnostics="NL.route.lijn" role="ERROR" test="exists(key('el', (netex:LineRef | netex:FlexibleLineRef)/@ref))">Route <sch:value-of select="@id"/> verwijst niet naar een lijn die in het bestand staat</sch:assert>
  </sch:rule>
  <sch:rule context="netex:RoutePoint">
    <sch:assert id="NL.routepunt.positie" diagnostics="NL.routepunt.positie" role="ERROR" test="exists(netex:Location/gml:pos) and matches((netex:Location/gml:pos)[1], '^\d+(\.\d+)?\s+\d+(\.\d+)?$')">RoutePoint <sch:value-of select="@id"/> heeft geen geldige positie (Location/gml:pos: twee niet-negatieve getallen), gevonden: '<sch:value-of select="netex:Location/gml:pos"/>'</sch:assert>
  </sch:rule>
</sch:pattern>
