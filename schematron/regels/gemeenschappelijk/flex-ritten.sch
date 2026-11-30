<?xml version="1.0" encoding="UTF-8"?>
<!-- Regels voor flexbestanden uit het document Flexvervoer-export (de genummerde regels FLEX.*). Ze gelden alleen als het bestand flexvervoer bevat ($flex). Variabelen en sleutels staan in _basis.sch, de oplossingen in _oplossingen.sch. -->
<sch:pattern id="FLEX.ritten" xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <sch:rule context="netex:TimetableFrame[$flex]">
    <sch:assert id="FLEX.TimetableFrame.NoticeAssignment.A" diagnostics="FLEX.TimetableFrame.NoticeAssignment.A" role="WARNING" test="exists(netex:vehicleJourneys/(netex:ServiceJourney | netex:TemplateServiceJourney))">TimetableFrame <sch:value-of select="@id"/> bevat geen enkele rit</sch:assert>
  </sch:rule>
  <sch:rule context="netex:AvailabilityCondition[$flex][netex:FromDate castable as xs:dateTime][netex:ToDate castable as xs:dateTime]">
    <sch:let name="dagen" value="days-from-duration(xs:dateTime((netex:ToDate)[1]) - xs:dateTime((netex:FromDate)[1])) + 1"/>
    <sch:let name="bits" value="replace((netex:ValidDayBits)[1], '\s+', '')"/>
    <sch:assert id="FLEX.TimetableFrame.AvailabilityCondition.A" diagnostics="FLEX.TimetableFrame.AvailabilityCondition.A" role="WARNING" test="xs:dateTime((netex:ToDate)[1]) ge xs:dateTime((netex:FromDate)[1])">AvailabilityCondition <sch:value-of select="@id"/>: de ToDate (<sch:value-of select="netex:ToDate"/>) ligt voor de FromDate (<sch:value-of select="netex:FromDate"/>)</sch:assert>
    <sch:assert id="FLEX.TimetableFrame.AvailabilityCondition.B" diagnostics="FLEX.TimetableFrame.AvailabilityCondition.B" role="WARNING" test="empty(netex:ValidDayBits) or string-length($bits) = $dagen">AvailabilityCondition <sch:value-of select="@id"/>: ValidDayBits heeft <sch:value-of select="string-length($bits)"/> posities, maar de periode van FromDate tot en met ToDate telt <sch:value-of select="$dagen"/> dagen</sch:assert>
  </sch:rule>
  <sch:rule context="netex:ServiceJourney[$flex] | netex:TemplateServiceJourney[$flex]">
    <sch:let name="ac" value="netex:validityConditions/(netex:AvailabilityCondition | netex:AvailabilityConditionRef/key('el', @ref))[not(normalize-space((netex:IsAvailable)[1]) = 'false')][netex:FromDate castable as xs:dateTime][netex:ToDate castable as xs:dateTime]"/>
    <!-- overlap = de perioden overlappen, er is een gedeelde dag in de ValidDayBits (zonder ValidDayBits telt elke dag) en de Timebands overlappen (zonder Timeband telt de hele dag; een EndTime op of voor de StartTime loopt tot het einde van de dag) -->
    <sch:assert id="FLEX.TimetableFrame.ServiceJourney.B" diagnostics="FLEX.TimetableFrame.ServiceJourney.B" role="WARNING" test="every $a in $ac satisfies every $b in $ac satisfies ($a is $b
      or xs:dateTime($a/netex:ToDate) lt xs:dateTime($b/netex:FromDate) or xs:dateTime($b/netex:ToDate) lt xs:dateTime($a/netex:FromDate)
      or (exists($a/netex:ValidDayBits) and exists($b/netex:ValidDayBits) and not(some $i in 1 to string-length(replace(($a/netex:ValidDayBits)[1], '\s+', '')) satisfies (substring(replace(($a/netex:ValidDayBits)[1], '\s+', ''), $i, 1) = '1' and substring(replace(($b/netex:ValidDayBits)[1], '\s+', ''), $i - days-from-duration(xs:dateTime($b/netex:FromDate) - xs:dateTime($a/netex:FromDate)), 1) = '1')))
      or (exists($a/netex:timebands/netex:Timeband[netex:StartTime castable as xs:time][netex:EndTime castable as xs:time]) and exists($b/netex:timebands/netex:Timeband[netex:StartTime castable as xs:time][netex:EndTime castable as xs:time])
          and not(some $s in $a/netex:timebands/netex:Timeband[netex:StartTime castable as xs:time][netex:EndTime castable as xs:time], $t in $b/netex:timebands/netex:Timeband[netex:StartTime castable as xs:time][netex:EndTime castable as xs:time] satisfies
            ((xs:time($t/netex:EndTime) le xs:time($t/netex:StartTime) or xs:time($s/netex:StartTime) lt xs:time($t/netex:EndTime)) and (xs:time($s/netex:EndTime) le xs:time($s/netex:StartTime) or xs:time($t/netex:StartTime) lt xs:time($s/netex:EndTime))))))">rit <sch:value-of select="@id"/> heeft AvailabilityConditions die op dezelfde dag en tijd gelden: <sch:value-of select="string-join($ac/@id, ', ')"/></sch:assert>
  </sch:rule>
</sch:pattern>
