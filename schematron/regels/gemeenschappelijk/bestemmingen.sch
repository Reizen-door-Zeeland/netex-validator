<?xml version="1.0" encoding="UTF-8"?>
<!-- bestemmingscodes en tekstlengtes. Variabelen en sleutels staan in _basis.sch. -->
<sch:pattern id="NL.regels.bestemmingen" xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <sch:rule context="netex:DestinationDisplay">
    <sch:let name="code" value="string((netex:privateCodes/netex:PrivateCode[@type = 'DestinationCode'])[1])"/>
    <sch:assert id="NL.bestemmingscode.aanwezig" diagnostics="NL.bestemmingscode.aanwezig" role="ERROR" test="exists(netex:privateCodes/netex:PrivateCode[@type = 'DestinationCode'])">DestinationDisplay <sch:value-of select="@id"/> heeft geen PrivateCode van het type DestinationCode</sch:assert>
    <sch:assert id="NL.bestemmingscode.lengte" diagnostics="NL.bestemmingscode.lengte" role="ERROR" test="string-length($code) le 10">de DestinationCode '<sch:value-of select="$code"/>' van <sch:value-of select="@id"/> is langer dan 10 tekens (KV7/8)</sch:assert>
    <sch:assert id="NL.bestemmingscode.uniek" diagnostics="NL.bestemmingscode.uniek" role="ERROR" test="$code = '' or count(key('destcode', $code)) = 1">de DestinationCode '<sch:value-of select="$code"/>' komt bij meer dan één DestinationDisplay voor</sch:assert>
  </sch:rule>
  <sch:rule context="netex:DestinationDisplayVariant">
    <!-- de lengte is het getal aan het eind van het id van de BISON DisplayTextLength, bijvoorbeeld BISON:DisplayTextLength:24 -->
    <sch:let name="max" value="replace(normalize-space((netex:Extensions/netex:MaxLength)[1]), '^.*:(\d+)$', '$1')"/>
    <sch:assert id="NL.bestemmingstekst.onbekend" diagnostics="NL.bestemmingstekst.onbekend" role="ERROR" test="$max castable as xs:integer">DestinationDisplayVariant <sch:value-of select="@id"/> verwijst naar een onbekende lengte '<sch:value-of select="netex:Extensions/netex:MaxLength"/>'</sch:assert>
    <sch:assert id="NL.bestemmingstekst.naam" diagnostics="NL.bestemmingstekst.naam" role="ERROR" test="not($max castable as xs:integer) or string-length((netex:Name)[1]) le xs:integer($max)">de tekst '<sch:value-of select="netex:Name"/>' van DestinationDisplayVariant <sch:value-of select="@id"/> is langer dan <sch:value-of select="$max"/> tekens</sch:assert>
    <sch:assert id="NL.bestemmingstekst.via" diagnostics="NL.bestemmingstekst.via" role="ERROR" test="not($max castable as xs:integer) or (every $v in netex:vias/netex:Via/netex:Name satisfies string-length($v) le xs:integer($max))">een via-tekst van DestinationDisplayVariant <sch:value-of select="@id"/> is langer dan <sch:value-of select="$max"/> tekens</sch:assert>
  </sch:rule>
</sch:pattern>
