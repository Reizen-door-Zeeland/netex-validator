<?xml version="1.0" encoding="UTF-8"?>
<!-- lijnen (vaste lijnen). Variabelen en sleutels staan in _basis.sch. -->
<sch:pattern id="NL.regels.lijnen" xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <sch:rule context="netex:ServiceFrame/netex:lines/netex:Line">
    <sch:let name="lpn" value="string((netex:privateCodes/netex:PrivateCode[@type = 'LinePlanningNumber'])[1])"/>
    <sch:assert id="NL.lijn.planningnummer.aanwezig" diagnostics="NL.lijn.planningnummer.aanwezig" role="ERROR" test="exists(netex:privateCodes/netex:PrivateCode[@type = 'LinePlanningNumber'])">Line <sch:value-of select="@id"/> mist de PrivateCode van het type LinePlanningNumber</sch:assert>
    <!-- in een flexbestand ($flex) zijn PublicCode en Vetag-nummer optioneel (flexdocument 11.3: 0:1); het LinePlanningNumber blijft verplicht (FLEX.ServiceFrame.Line.C) -->
    <sch:assert id="NL.lijn.publiccode" diagnostics="NL.lijn.publiccode" role="ERROR" test="$flex or exists(netex:PublicCode)">Line <sch:value-of select="@id"/> mist de PublicCode</sch:assert>
    <sch:assert id="NL.lijn.vetag.aanwezig" diagnostics="NL.lijn.vetag.aanwezig" role="ERROR" test="$flex or netex:TransportMode = 'water' or exists(netex:ExternalLineRef/@ref)">Line <sch:value-of select="@id"/> heeft geen Vetag-nummer (ExternalLineRef/@ref)</sch:assert>
    <!-- 1 tot 3 cijfers; het 9.4.0-voorbeeld van BISON schrijft NL:34, dus dat voorvoegsel is hier toegestaan -->
    <sch:assert id="NL.lijn.vetag.formaat" diagnostics="NL.lijn.vetag.formaat" role="ERROR" test="netex:TransportMode = 'water' or empty(netex:ExternalLineRef/@ref) or matches((netex:ExternalLineRef/@ref)[1], '^(NL:)?\d{1,3}$')">Line <sch:value-of select="@id"/> heeft een ongeldig Vetag-nummer '<sch:value-of select="netex:ExternalLineRef/@ref"/>' (1 tot 3 cijfers)</sch:assert>
    <sch:assert id="NL.lijn.planningnummer.uniek" diagnostics="NL.lijn.planningnummer.uniek" role="ERROR" test="$lpn = '' or count(key('lpn', $lpn)) = 1">het LinePlanningNumber <sch:value-of select="$lpn"/> van Line <sch:value-of select="@id"/> komt bij meer dan één Line voor (de ontvanger kan dit afkeuren als de lijnen op dezelfde dag rijden)</sch:assert>
    <sch:assert id="NL.lijngroep.lid" diagnostics="NL.lijngroep.lid" role="WARNING" test="empty(ancestor::netex:ServiceFrame/netex:groupsOfLines) or exists(ancestor::netex:ServiceFrame/netex:groupsOfLines/netex:GroupOfLines/netex:members/netex:*[@ref = current()/@id])">Line <sch:value-of select="@id"/> staat in geen enkele GroupOfLines</sch:assert>
    <sch:assert id="NL.lijn.concessiegebied" diagnostics="NL.lijn.concessiegebied" role="WARNING" test="every $a in key('el', @responsibilitySetRef)/netex:roles/netex:ResponsibilityRoleAssignment/netex:ResponsibleAreaRef/@ref satisfies empty(key('el', $a)[self::netex:TransportAdministrativeZone])">Line <sch:value-of select="@id"/> verwijst via ResponsibilitySet <sch:value-of select="@responsibilitySetRef"/> naar een TransportAdministrativeZone die in het bestand zelf is gedefinieerd; dat moet een zone uit de centrale DOVA-lijst zijn</sch:assert>
  </sch:rule>
  <sch:rule context="netex:GroupOfLines/netex:members/netex:*[@ref]">
    <sch:assert id="NL.lijngroep.verwijzing" diagnostics="NL.lijngroep.verwijzing" role="WARNING" test="exists(key('el', @ref))">GroupOfLines <sch:value-of select="ancestor::netex:GroupOfLines/@id"/> verwijst naar lijn <sch:value-of select="@ref"/>, die niet in het bestand staat</sch:assert>
  </sch:rule>
</sch:pattern>
