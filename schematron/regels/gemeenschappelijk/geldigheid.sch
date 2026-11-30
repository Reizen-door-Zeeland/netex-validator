<?xml version="1.0" encoding="UTF-8"?>
<!-- geldigheidsperiode. Variabelen en sleutels staan in _basis.sch. -->
<sch:pattern id="NL.regels.geldigheid" xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <sch:rule context="netex:CompositeFrame[substring((netex:ValidBetween/netex:FromDate)[1], 1, 10) castable as xs:date and substring((netex:ValidBetween/netex:ToDate)[1], 1, 10) castable as xs:date]">
    <sch:let name="van" value="xs:date(substring((netex:ValidBetween/netex:FromDate)[1], 1, 10))"/>
    <sch:let name="tot" value="xs:date(substring((netex:ValidBetween/netex:ToDate)[1], 1, 10))"/>
    <sch:assert id="NL.geldigheid.volgorde" diagnostics="NL.geldigheid.volgorde" role="WARNING" test="$van le $tot">de geldigheid begint (<sch:value-of select="$van"/>) na het einde (<sch:value-of select="$tot"/>)</sch:assert>
    <sch:assert id="NL.geldigheid.verlopen" diagnostics="NL.geldigheid.verlopen" role="WARNING" test="$tot gt current-date()">de einddatum (<sch:value-of select="$tot"/>) ligt niet na vandaag: bij levering vandaag kan dit bestand nooit geldig worden</sch:assert>
  </sch:rule>
</sch:pattern>
