<?xml version="1.0" encoding="UTF-8"?>
<!-- Regels voor flexbestanden uit het document Flexvervoer-export (de genummerde regels FLEX.*). Ze gelden alleen als het bestand flexvervoer bevat ($flex). Variabelen en sleutels staan in _basis.sch, de oplossingen in _oplossingen.sch. -->
<sch:pattern id="FLEX.identificatie" xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <sch:rule context="netex:*[$flex][@id][@version]">
    <sch:assert id="FLEX.Algemeen.Elementidentificatie.A.version" diagnostics="FLEX.Algemeen.Elementidentificatie.A.version" role="WARNING" test="matches(@version, '^\d+$') or @version = 'any'">het version-attribuut van <sch:value-of select="name()"/> <sch:value-of select="@id"/> moet een getal zijn (of any), gevonden: '<sch:value-of select="@version"/>'</sch:assert>
  </sch:rule>
</sch:pattern>
