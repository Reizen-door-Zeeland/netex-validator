<?xml version="1.0" encoding="UTF-8"?>
<!-- opbouw van ids. Variabelen en sleutels staan in _basis.sch. -->
<sch:pattern id="NL.regels.naamgeving" xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <!-- voorgedefinieerde typen (BISON, DOVA) vallen buiten de regel -->
  <sch:rule context="netex:CompositeFrame[exists(netex:TypeOfFrameRef[ends-with(@ref, ':NL_TT_BASELINE')])]//netex:*[@id][not(self::netex:Authority | self::netex:Codespace | self::netex:TransportAdministrativeZone | self::netex:TypeOfFrame | self::netex:TypeOfService | self::netex:TypeOfActivation | self::netex:TypeOfEquipment | self::netex:TypeOfOrganisation | self::netex:TypeOfResponsibilityRole | self::netex:DisplayTextLength | self::netex:Network | self::netex:TariffZone)]">
    <sch:let name="delen" value="tokenize(@id, ':')"/>
    <sch:assert id="NL.id.formaat" diagnostics="NL.id.formaat" role="ERROR" test="count($delen) >= 4 and (every $d in $delen[position() le 3] satisfies normalize-space($d) != '') and normalize-space(string-join($delen[position() ge 4], ':')) != ''">het id '<sch:value-of select="@id"/>' van <sch:name/> volgt niet NL:&lt;Codespace&gt;:&lt;ObjectType&gt;:&lt;Waarde&gt;</sch:assert>
    <sch:assert id="NL.id.land" diagnostics="NL.id.land" role="ERROR" test="count($delen) lt 4 or $delen[1] = 'NL'">het id '<sch:value-of select="@id"/>' van <sch:name/> moet met NL: beginnen</sch:assert>
    <sch:assert id="NL.id.objecttype" diagnostics="NL.id.objecttype" role="WARNING" test="count($delen) lt 4 or $delen[3] = local-name()">het objecttype in het id '<sch:value-of select="@id"/>' is niet gelijk aan de elementnaam <sch:name/></sch:assert>
  </sch:rule>
</sch:pattern>
