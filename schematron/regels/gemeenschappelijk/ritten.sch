<?xml version="1.0" encoding="UTF-8"?>
<!-- ritten: rijtijden, ritnummer, flex tegenover vast. Variabelen en sleutels staan in _basis.sch. -->
<sch:pattern id="NL.regels.ritten" xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <sch:rule context="netex:ServiceJourney | netex:DeadRun">
    <sch:let name="patroon" value="key('el', (netex:ServiceJourneyPatternRef | netex:DeadRunJourneyPatternRef)/@ref)"/>
    <sch:let name="route" value="key('el', $patroon/netex:RouteRef/@ref)"/>
    <sch:let name="lijn" value="key('el', ($route/netex:LineRef | $route/netex:FlexibleLineRef)/@ref)"/>
    <sch:let name="tdt" value="key('el', netex:TimeDemandTypeRef/@ref)"/>
    <sch:let name="rijtijd" value="$tdt/netex:runTimes/netex:JourneyRunTime/netex:TimingLinkRef/@ref/string()"/>
    <sch:let name="patroonlinks" value="$patroon/netex:pointsInSequence/netex:*/netex:OnwardTimingLinkRef/@ref/string()"/>
    <sch:let name="nummer" value="normalize-space((netex:privateCodes/netex:PrivateCode[@type = 'JourneyNumber'])[1])"/>
    <sch:assert id="NL.rijtijden.aantal" diagnostics="NL.rijtijden.aantal" role="ERROR" test="empty($tdt) or empty($patroon) or count($rijtijd) = count($patroonlinks)">rit <sch:value-of select="@id"/> heeft <sch:value-of select="count($rijtijd)"/> TimingLinks in de rijtijden (TimeDemandType) en <sch:value-of select="count($patroonlinks)"/> in het ritpatroon</sch:assert>
    <sch:assert id="NL.rijtijden.links" diagnostics="NL.rijtijden.links" role="ERROR" test="empty($tdt) or empty($patroon) or count($rijtijd) != count($patroonlinks) or (every $l in distinct-values(($rijtijd, $patroonlinks)) satisfies count($rijtijd[. = $l]) = count($patroonlinks[. = $l]))">de TimingLinks van rit <sch:value-of select="@id"/> in de rijtijden en in het ritpatroon zijn niet dezelfde: alleen in de rijtijden: <sch:value-of select="distinct-values($rijtijd[not(. = $patroonlinks)])"/>; alleen in het patroon: <sch:value-of select="distinct-values($patroonlinks[not(. = $rijtijd)])"/></sch:assert>
    <sch:assert id="NL.ritnummer" diagnostics="NL.ritnummer" role="ERROR" test="$nummer = '' or ($nummer castable as xs:integer and xs:integer($nummer) lt 1000000)">ongeldig ritnummer '<sch:value-of select="$nummer"/>' bij <sch:value-of select="@id"/>: moet een geheel getal onder 1.000.000 zijn (KV7/8)</sch:assert>
    <sch:assert id="NL.rit.dynamic-print" diagnostics="NL.rit.dynamic-print" role="WARNING" test="self::netex:DeadRun or not((netex:Dynamic = 'never' and netex:Print = 'true') or (netex:Dynamic = 'always' and netex:Print = 'false'))">ServiceJourney <sch:value-of select="@id"/> heeft een onjuiste combinatie Dynamic='<sch:value-of select="netex:Dynamic"/>' en Print='<sch:value-of select="netex:Print"/>'</sch:assert>
    <sch:assert id="NL.vasterit.route" diagnostics="NL.vasterit.route" role="ERROR" test="self::netex:DeadRun or empty($route[self::netex:FlexibleRoute])">ServiceJourney <sch:value-of select="@id"/> ligt op een FlexibleRoute (<sch:value-of select="$route/@id"/>); een rit op een flexibele route moet een TemplateServiceJourney zijn</sch:assert>
    <sch:assert id="NL.vasterit.lijn" diagnostics="NL.vasterit.lijn" role="ERROR" test="self::netex:DeadRun or empty($lijn[self::netex:FlexibleLine])">ServiceJourney <sch:value-of select="@id"/> ligt op een FlexibleLine (<sch:value-of select="$lijn/@id"/>); een rit op een flexibele lijn moet een TemplateServiceJourney zijn</sch:assert>
  </sch:rule>
  <sch:rule context="netex:TemplateServiceJourney">
    <sch:let name="patroon" value="key('el', netex:ServiceJourneyPatternRef/@ref)"/>
    <sch:let name="route" value="key('el', $patroon/netex:RouteRef/@ref)"/>
    <sch:let name="lijn" value="key('el', ($route/netex:LineRef | $route/netex:FlexibleLineRef)/@ref)"/>
    <sch:let name="nummer" value="normalize-space((netex:privateCodes/netex:PrivateCode[@type = 'JourneyNumber'])[1])"/>
    <sch:assert id="NL.ritnummer" diagnostics="NL.ritnummer" role="ERROR" test="$nummer = '' or ($nummer castable as xs:integer and xs:integer($nummer) lt 1000000)">ongeldig ritnummer '<sch:value-of select="$nummer"/>' bij <sch:value-of select="@id"/>: moet een geheel getal onder 1.000.000 zijn (KV7/8)</sch:assert>
    <sch:assert id="NL.flexrit.patroon" diagnostics="NL.flexrit.patroon" role="ERROR" test="exists($patroon) and exists($route)">TemplateServiceJourney <sch:value-of select="@id"/>: het ritpatroon of de route daarvan staat niet in het bestand</sch:assert>
    <sch:assert id="NL.flexrit.route" diagnostics="NL.flexrit.route" role="ERROR" test="empty($route) or exists($route[self::netex:FlexibleRoute])">TemplateServiceJourney <sch:value-of select="@id"/> ligt op een vaste Route (<sch:value-of select="$route/@id"/>); dat moet een FlexibleRoute zijn</sch:assert>
    <sch:assert id="NL.flexrit.lijn" diagnostics="NL.flexrit.lijn" role="ERROR" test="empty($route) or exists($lijn[self::netex:FlexibleLine])">TemplateServiceJourney <sch:value-of select="@id"/> ligt op een vaste Line (<sch:value-of select="$lijn/@id"/>); dat moet een FlexibleLine zijn</sch:assert>
  </sch:rule>
</sch:pattern>
