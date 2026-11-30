<?xml version="1.0" encoding="UTF-8"?>
<!-- GEGENEREERD door schematron/tools/xsd2sch.py uit de NL XSD 9.3.0: niet met de hand wijzigen.
     waarden: waarden van elementen: enumeraties, patronen, lengtes, datatypen, vaste waarden.
     Bereik: 9.3.0 (alleen wat afwijkt van de gemeenschappelijke regels). Geen zelfstandig schema: gebruik schematron/nl-<versie>.sch. -->
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" queryBinding="xslt2">
  <sch:pattern id="XSD.waarden.9_3_0">
    <sch:rule context="netex:FlexibleLine/netex:Monitored">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:boolean"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TemplateServiceJourney/netex:Monitored">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:boolean"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BookingMethods">
      <sch:assert id="XSD.BookingMethodListOfEnumerations.waarde" diagnostics="opl.waarde" test="every $t in tokenize(normalize-space(.), ' ')[.] satisfies (normalize-space($t) = ('callDriver', 'callOffice', 'online', 'other', 'phoneAtStop', 'text', 'none', 'app'))">elke waarde in <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: callDriver, callOffice, online, other, phoneAtStop, text, none, app)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultLocationSystem">
      <sch:assert id="XSD.normalizedString.vast" diagnostics="opl.vast" test="string(.) = '' or normalize-space(.) = 'EPSG:28992'"><sch:name/> moet de vaste waarde 'EPSG:28992' hebben (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TemplateVehicleJourneyType">
      <sch:assert id="XSD.TemplateVehicleJourneyTypeEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) = ('headway', 'rhythmic', 'other'))"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: headway, rhythmic, other)</sch:assert>
      <sch:assert id="XSD.TemplateVehicleJourneyTypeEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:NMTOKEN)"><sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
      <sch:assert id="XSD.TemplateVehicleJourneyTypeEnumeration.vast" diagnostics="opl.vast" test="string(.) = '' or normalize-space(.) = 'headway'"><sch:name/> moet de vaste waarde 'headway' hebben (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
  </sch:pattern>
</sch:schema>
