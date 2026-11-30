<?xml version="1.0" encoding="UTF-8"?>
<!-- Regels voor flexbestanden uit het document Flexvervoer-export (de genummerde regels FLEX.*). Ze gelden alleen als het bestand flexvervoer bevat ($flex). Sinds de errata van 2026 is de volgorde breedtegraad, lengtegraad. Variabelen en sleutels staan in _basis.sch, de oplossingen in _oplossingen.sch. -->
<sch:pattern id="FLEX.coordinaten" xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <sch:rule context="gml:pos[$flex]">
    <sch:let name="p" value="tokenize(normalize-space(.), ' ')"/>
    <sch:assert id="FLEX.GML.pos.A" diagnostics="FLEX.GML.pos.A" role="WARNING" test="count($p) = 2 and (every $x in $p satisfies matches($x, '^[+-]?\d+(\.\d+)?$')) and abs(number($p[1])) le 90 and abs(number($p[2])) le 180">gml:pos bevat geen geldige WGS-84-coordinaat (breedtegraad en lengtegraad): '<sch:value-of select="."/>'</sch:assert>
    <sch:assert id="FLEX.GML.pos.volgorde" diagnostics="FLEX.GML.pos.volgorde" role="WARNING" test="not(count($p) = 2 and (every $x in $p satisfies matches($x, '^[+-]?\d+(\.\d+)?$')) and number($p[1]) ge 2 and number($p[1]) le 8 and number($p[2]) ge 49 and number($p[2]) le 55)">gml:pos lijkt lengtegraad en breedtegraad te hebben omgedraaid: '<sch:value-of select="."/>'</sch:assert>
  </sch:rule>
  <sch:rule context="gml:posList[$flex]">
    <sch:let name="p" value="tokenize(normalize-space(.), ' ')"/>
    <sch:assert id="FLEX.GML.posList.A" diagnostics="FLEX.GML.posList.A" role="WARNING" test="count($p) ge 4 and count($p) mod 2 = 0 and (every $x in $p satisfies matches($x, '^[+-]?\d+(\.\d+)?$')) and (every $i in 1 to count($p) satisfies abs(number($p[$i])) le (if ($i mod 2 = 1) then 90 else 180))">gml:posList bevat geen geldig pad van WGS-84-coordinaten (minstens twee punten, per punt breedtegraad en lengtegraad); aantal getallen: <sch:value-of select="count($p)"/></sch:assert>
    <sch:assert id="FLEX.GML.posList.volgorde" diagnostics="FLEX.GML.posList.volgorde" role="WARNING" test="not(count($p) ge 2 and matches($p[1], '^[+-]?\d+(\.\d+)?$') and matches($p[2], '^[+-]?\d+(\.\d+)?$') and number($p[1]) ge 2 and number($p[1]) le 8 and number($p[2]) ge 49 and number($p[2]) le 55)">gml:posList lijkt lengtegraad en breedtegraad te hebben omgedraaid (begint met <sch:value-of select="$p[1]"/> <sch:value-of select="$p[2]"/>)</sch:assert>
  </sch:rule>
</sch:pattern>
