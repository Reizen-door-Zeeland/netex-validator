<?xml version="1.0" encoding="UTF-8"?>
<!-- GEGENEREERD door schematron/tools/xsd2sch.py uit de NL XSD 9.4.1-draft: niet met de hand wijzigen.
     waarden: waarden van elementen: enumeraties, patronen, lengtes, datatypen, vaste waarden.
     Bereik: 9.4.1-draft (alleen wat afwijkt van de gemeenschappelijke regels). Geen zelfstandig schema: gebruik schematron/nl-<versie>.sch. -->
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" queryBinding="xslt2">
  <sch:pattern id="XSD.waarden.9_4_1_draft">
    <sch:rule context="netex:BookingMethods">
      <sch:assert id="XSD.BookingMethodListOfEnumerations.waarde" diagnostics="opl.waarde" test="every $t in tokenize(normalize-space(.), ' ')[.] satisfies (normalize-space($t) = ('callDriver', 'callOffice', 'online', 'other', 'phoneAtStop', 'text', 'mobileApp', 'atOffice', 'none'))">elke waarde in <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: callDriver, callOffice, online, other, phoneAtStop, text, mobileApp, atOffice, none)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DayOffset">
      <sch:assert id="XSD.integer.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:integer"><sch:name/> moet van het type xs:integer zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultLocationSystem">
      <sch:assert id="XSD.normalizedString.vast" diagnostics="opl.vast" test="string(.) = '' or normalize-space(.) = 'EPSG:4326'"><sch:name/> moet de vaste waarde 'EPSG:4326' hebben (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MaximumBookingPeriod">
      <sch:assert id="XSD.duration.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:duration"><sch:name/> moet van het type xs:duration zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MaximumTravelDistance">
      <sch:assert id="XSD.DistanceType.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:decimal"><sch:name/> moet van het type xs:decimal zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MinimumPublicTransportTravelTimeDifferenceAbsolute">
      <sch:assert id="XSD.duration.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:duration"><sch:name/> moet van het type xs:duration zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MinimumPublicTransportTravelTimeDifferenceFactor">
      <sch:assert id="XSD.decimal.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:decimal"><sch:name/> moet van het type xs:decimal zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MinimumTravelDistance">
      <sch:assert id="XSD.DistanceType.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:decimal"><sch:name/> moet van het type xs:decimal zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:NoPublicTransportWindow">
      <sch:assert id="XSD.duration.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:duration"><sch:name/> moet van het type xs:duration zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SafeDurationFactor">
      <sch:assert id="XSD.decimal.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:decimal"><sch:name/> moet van het type xs:decimal zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SafeDurationOffset">
      <sch:assert id="XSD.positiveInteger.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:positiveInteger"><sch:name/> moet van het type xs:positiveInteger zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
  </sch:pattern>
</sch:schema>
