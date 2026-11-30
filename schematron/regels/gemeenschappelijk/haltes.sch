<?xml version="1.0" encoding="UTF-8"?>
<!-- haltes, haltekoppelingen en het CHB. Variabelen en sleutels staan in _basis.sch. -->
<sch:pattern id="NL.regels.haltes" xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <sch:rule context="netex:ScheduledStopPoint">
    <sch:let name="usc" value="string((netex:privateCodes/netex:PrivateCode[@type = 'UserStopCode'])[1])"/>
    <sch:assert id="NL.haltecode.aanwezig" diagnostics="NL.haltecode.aanwezig" role="WARNING" test="exists(netex:privateCodes/netex:PrivateCode[@type = 'UserStopCode'])">ScheduledStopPoint <sch:value-of select="@id"/> heeft geen PrivateCode van het type UserStopCode</sch:assert>
    <sch:assert id="NL.haltecode.leeg" diagnostics="NL.haltecode.leeg" role="WARNING" test="empty(netex:privateCodes/netex:PrivateCode[@type = 'UserStopCode']) or normalize-space($usc) != ''">de UserStopCode van ScheduledStopPoint <sch:value-of select="@id"/> is leeg</sch:assert>
    <sch:assert id="NL.haltecode.uniek" diagnostics="NL.haltecode.uniek" role="WARNING" test="normalize-space($usc) = '' or count(key('usc', $usc)) = 1">de UserStopCode <sch:value-of select="$usc"/> komt bij meer dan één ScheduledStopPoint voor (de ontvanger kan dit afkeuren als beide op dezelfde dag worden gebruikt)</sch:assert>
    <sch:assert id="NL.haltekoppeling.aanwezig" diagnostics="NL.haltekoppeling.aanwezig" role="ERROR" test="normalize-space($usc) = '' or exists(ancestor::netex:ServiceFrame/netex:stopAssignments/netex:PassengerStopAssignment[netex:ScheduledStopPointRef/@ref = current()/@id][netex:QuayRef/@ref]) or ($flex and exists(ancestor::netex:ServiceFrame/netex:stopAssignments/netex:FlexibleStopAssignment[netex:ScheduledStopPointRef/@ref = current()/@id]))">voor UserStopCode <sch:value-of select="$usc"/> (ScheduledStopPoint <sch:value-of select="@id"/>) staat in hetzelfde ServiceFrame geen PassengerStopAssignment met een QuayRef; in een flexbestand telt ook een FlexibleStopAssignment. Buiten flex telt een FlexibleStopAssignment niet</sch:assert>
    <sch:assert id="NL.haltekoppeling.dubbel" diagnostics="NL.haltekoppeling.dubbel" role="WARNING" test="count(key('psa', @id)) le 1">ScheduledStopPoint <sch:value-of select="@id"/> heeft <sch:value-of select="count(key('psa', @id))"/> PassengerStopAssignments; er is er één per UserStopCode toegestaan</sch:assert>
  </sch:rule>
  <sch:rule context="netex:TimingPoint">
    <sch:assert id="NL.timingpoint.haltecode" diagnostics="NL.timingpoint.haltecode" role="ERROR" test="exists(netex:privateCodes/netex:PrivateCode[@type = 'UserStopCode'])">TimingPoint <sch:value-of select="@id"/> heeft geen PrivateCode van het type UserStopCode</sch:assert>
  </sch:rule>
  <sch:rule context="netex:PassengerStopAssignment/netex:QuayRef">
    <sch:let name="quay" value="if (matches(@ref, '^(NL:)*CHB:Quay:.+$')) then concat('NL:Q:', replace(@ref, '^(NL:)*CHB:Quay:', '')) else string(@ref)"/>
    <sch:assert id="NL.quayref.leeg" diagnostics="NL.quayref.leeg" role="ERROR" test="normalize-space(@ref) != ''">PassengerStopAssignment <sch:value-of select="../@id"/> heeft een QuayRef zonder ref</sch:assert>
    <sch:assert id="NL.quayref.formaat" diagnostics="NL.quayref.formaat" role="WARNING" test="normalize-space(@ref) = '' or matches(@ref, '^(NL|BE|DE):CHB:Quay:\S+$')">de QuayRef '<sch:value-of select="@ref"/>' van <sch:value-of select="../@id"/> volgt niet NL:CHB:Quay:&lt;nummer&gt; (het profiel schrijft dit formaat voor)</sch:assert>
    <sch:let name="nummer" value="replace($quay, '^[A-Z]{2}:Q:', '')"/>
    <sch:let name="elders" value="(for $land in ('BE', 'DE', 'NL') return key('quay', concat($land, ':Q:', $nummer), $centraal))[1]/@id"/>
    <sch:assert id="NL.quayref.chb" diagnostics="NL.quayref.chb" role="WARNING" test="normalize-space(@ref) = '' or not(starts-with($quay, 'NL:Q:')) or exists(key('quay', $quay, $centraal)) or exists($elders)">quay <sch:value-of select="$quay"/> (QuayRef van <sch:value-of select="../@id"/>) staat niet in het CHB (stand van de CHB-export in centraal.xml)</sch:assert>
    <sch:assert id="NL.quayref.land" diagnostics="NL.quayref.land" role="WARNING" test="normalize-space(@ref) = '' or not(starts-with($quay, 'NL:Q:')) or exists(key('quay', $quay, $centraal)) or empty($elders)">quay <sch:value-of select="$quay"/> (QuayRef van <sch:value-of select="../@id"/>) staat in het CHB als <sch:value-of select="$elders"/>: de landcode in de QuayRef klopt niet</sch:assert>
  </sch:rule>
</sch:pattern>
