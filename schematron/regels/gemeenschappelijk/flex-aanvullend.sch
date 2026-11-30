<?xml version="1.0" encoding="UTF-8"?>
<!-- Eigen aanvullende regels voor flexbestanden ($flex), afgeleid uit de lopende tekst van het flexdocument (geen genummerde regels)
     en uit wat 9292 van een flexlevering gebruikt. Bronnen: concept Flexvervoer 9.4.1 van 6 juli 2026, par. 4.4.2, 4.6.3 en 12.3.1,
     en de afstemming met 9292 (najaar 2026). Allemaal waarschuwingen. Variabelen en sleutels staan in _basis.sch. -->
<sch:pattern id="FLEX.aanvullend" xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <!-- par. 4.4.2: een ritpatroon met twee keer dezelfde halte betekent "van elke halte naar elke halte in dit gebied"; dat punt moet dus een flexgebied zijn -->
  <sch:rule context="netex:ServiceJourneyPattern[$flex][count(netex:pointsInSequence/*) = 2][(netex:pointsInSequence/*[1]/netex:ScheduledStopPointRef/@ref)[1] = (netex:pointsInSequence/*[2]/netex:ScheduledStopPointRef/@ref)[1]]">
    <sch:let name="punt" value="string((netex:pointsInSequence/*[1]/netex:ScheduledStopPointRef/@ref)[1])"/>
    <sch:assert id="FLEX.aanvullend.zelfde-punt" diagnostics="FLEX.aanvullend.zelfde-punt" role="WARNING" test="exists(key('fsa', $punt))">ritpatroon <sch:value-of select="@id"/> gaat van <sch:value-of select="$punt"/> naar hetzelfde punt, maar dat punt is geen flexgebied (er is geen FlexibleStopAssignment voor)</sch:assert>
  </sch:rule>
  <!-- par. 4.6.3: zonder Timeband geldt de dienst de hele dag -->
  <sch:rule context="netex:AvailabilityCondition[$flex][empty(netex:timebands/netex:Timeband)]">
    <sch:assert id="FLEX.aanvullend.hele-dag" diagnostics="FLEX.aanvullend.hele-dag" role="WARNING" test="empty(key('ref', @id)[self::netex:AvailabilityConditionRef]/ancestor::netex:ServiceJourney[empty(netex:DepartureTime)])">AvailabilityCondition <sch:value-of select="@id"/> heeft geen Timeband en hoort bij een rit zonder vertrektijd: de flexdienst geldt dan de hele dag (24 uur)</sch:assert>
  </sch:rule>
  <!-- par. 12.3.1: reserveringsopties zijn verplicht voor flexlijnen; 9292 toont de BookingNote bij het reisadvies en verwijst door met de BookingUrl -->
  <sch:rule context="netex:ServiceFrame/netex:lines/netex:Line[$flex][exists(key('rit_lijn', @id)[netex:FlexibleServiceProperties or netex:FlexibleServicePropertiesRef])]">
    <sch:let name="ba" value="netex:bookingArrangements/netex:BookingArrangement"/>
    <sch:assert id="FLEX.aanvullend.reserveren" diagnostics="FLEX.aanvullend.reserveren" role="WARNING" test="exists($ba)">Line <sch:value-of select="@id"/> heeft flexritten maar geen bookingArrangements</sch:assert>
    <sch:assert id="FLEX.aanvullend.reserveertekst" diagnostics="FLEX.aanvullend.reserveertekst" role="WARNING" test="empty($ba) or (some $n in $ba/netex:BookingNote satisfies normalize-space($n) != '')">Line <sch:value-of select="@id"/> heeft geen BookingNote; 9292 toont die tekst bij het reisadvies</sch:assert>
    <sch:assert id="FLEX.aanvullend.reserveerlink" diagnostics="FLEX.aanvullend.reserveerlink" role="WARNING" test="empty($ba) or (some $u in ($ba/netex:BookingUrl, $ba/netex:BookingContact/netex:Url) satisfies normalize-space($u) != '')">Line <sch:value-of select="@id"/> heeft geen BookingUrl en geen Url bij het BookingContact; een reisplanner kan de reiziger dan niet doorverwijzen</sch:assert>
  </sch:rule>
</sch:pattern>
