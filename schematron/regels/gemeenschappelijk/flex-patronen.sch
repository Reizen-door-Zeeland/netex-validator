<?xml version="1.0" encoding="UTF-8"?>
<!-- Regels voor flexbestanden uit het document Flexvervoer-export (de genummerde regels FLEX.*). Ze gelden alleen als het bestand flexvervoer bevat ($flex). Variabelen en sleutels staan in _basis.sch, de oplossingen in _oplossingen.sch. -->
<sch:pattern id="FLEX.patronen" xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <sch:rule context="netex:ServiceJourneyPattern[$flex]">
    <sch:assert id="FLEX.ServiceFrame.ServiceJourneyPattern.A" diagnostics="FLEX.ServiceFrame.ServiceJourneyPattern.A" role="WARNING" test="count(netex:pointsInSequence/*) = 2">ritpatroon <sch:value-of select="@id"/> heeft <sch:value-of select="count(netex:pointsInSequence/*)"/> punten; een flexritpatroon heeft er altijd precies twee</sch:assert>
  </sch:rule>
  <sch:rule context="netex:ServiceJourneyPattern[$flex]/netex:pointsInSequence/netex:StopPointInJourneyPattern[not(preceding-sibling::*)]">
    <sch:assert id="FLEX.ServiceFrame.StopPointInJourneyPattern.B" diagnostics="FLEX.ServiceFrame.StopPointInJourneyPattern.B" role="WARNING" test="not(normalize-space((netex:ForBoarding)[1]) = 'false') and normalize-space((netex:ForAlighting)[1]) = 'false'">het eerste punt van ritpatroon <sch:value-of select="../../@id"/> moet alleen instappen toestaan (ForBoarding true, ForAlighting false)</sch:assert>
  </sch:rule>
  <sch:rule context="netex:ServiceJourneyPattern[$flex]/netex:pointsInSequence/netex:StopPointInJourneyPattern[not(following-sibling::*)]">
    <sch:assert id="FLEX.ServiceFrame.StopPointInJourneyPattern.C" diagnostics="FLEX.ServiceFrame.StopPointInJourneyPattern.C" role="WARNING" test="normalize-space((netex:ForBoarding)[1]) = 'false' and not(normalize-space((netex:ForAlighting)[1]) = 'false')">het laatste punt van ritpatroon <sch:value-of select="../../@id"/> moet alleen uitstappen toestaan (ForBoarding false, ForAlighting true)</sch:assert>
  </sch:rule>
  <sch:rule context="netex:TimingLink[$flex]">
    <sch:assert id="FLEX.ServiceFrame.TimingLink.A" diagnostics="FLEX.ServiceFrame.TimingLink.A" role="WARNING" test="netex:FromPointRef/@nameOfRefClass = 'ScheduledStopPoint' and netex:ToPointRef/@nameOfRefClass = 'ScheduledStopPoint'">TimingLink <sch:value-of select="@id"/>: FromPointRef en ToPointRef moeten nameOfRefClass="ScheduledStopPoint" hebben</sch:assert>
  </sch:rule>
</sch:pattern>
