<?xml version="1.0" encoding="UTF-8"?>
<!-- duur van rij-, wacht- en keertijden. Variabelen en sleutels staan in _basis.sch. -->
<sch:pattern id="NL.regels.tijden" xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <sch:rule context="netex:JourneyRunTime/netex:RunTime | netex:JourneyWaitTime/netex:WaitTime | netex:JourneyLayover/netex:Layover">
    <sch:assert id="NL.duur" diagnostics="NL.duur" role="ERROR" test=". castable as xs:dayTimeDuration and xs:dayTimeDuration(.) lt xs:dayTimeDuration('PT24H')"><sch:name/> van <sch:value-of select="../@id"/> is geen geldige duur onder 24 uur: '<sch:value-of select="."/>'</sch:assert>
  </sch:rule>
</sch:pattern>
