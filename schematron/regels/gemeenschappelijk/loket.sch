<?xml version="1.0" encoding="UTF-8"?>
<!-- Aanwijzingen van een loket (OpenGeo, 2 december 2026) bij een voorbeeldlevering: geen eisen uit het profiel of de XSD, wel wat
     een ontvanger opvalt. Daarom informatie of waarschuwing, nooit een fout. Per bestand hooguit één melding per regel, behalve bij
     telefoonnummers en voertuigtypen. Het verouderde attribuut order zit in de regels CEN.verouderd.* (9.4.1-draft/cen-verouderd.sch). Variabelen en sleutels staan in _basis.sch, de oplossingen in _oplossingen.sch. -->
<sch:pattern id="NL.regels.loket" xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <sch:rule context="netex:Phone">
    <sch:assert id="LOKET.telefoon.e164" diagnostics="LOKET.telefoon.e164" role="WARNING" test="matches(., '^\+[1-9][0-9]{6,14}$')">telefoonnummer '<sch:value-of select="."/>' van <sch:value-of select="name(..)"/> staat niet in de internationale notatie E.164</sch:assert>
  </sch:rule>
  <sch:rule context="netex:PassengerCapacity[normalize-space((netex:TotalCapacity)[1]) castable as xs:integer]">
    <sch:let name="totaal" value="xs:integer(normalize-space((netex:TotalCapacity)[1]))"/>
    <sch:let name="delen" value="sum((netex:SeatingCapacity | netex:StandingCapacity | netex:WheelchairPlaceCapacity)[normalize-space(.) castable as xs:integer]/xs:integer(normalize-space(.)))"/>
    <sch:assert id="LOKET.capaciteit.som" diagnostics="LOKET.capaciteit.som" role="INFO" test="$totaal ge $delen">PassengerCapacity <sch:value-of select="@id"/>: TotalCapacity (<sch:value-of select="$totaal"/>) is kleiner dan zitplaatsen, staanplaatsen en rolstoelplaatsen samen (<sch:value-of select="$delen"/>)</sch:assert>
  </sch:rule>
  <sch:rule context="netex:CompositeFrame[exists(netex:TypeOfFrameRef[ends-with(@ref, ':NL_TT_BASELINE')])][substring((netex:ValidBetween/netex:ToDate)[1], 1, 10) castable as xs:date][substring((/netex:PublicationDelivery/netex:PublicationTimestamp)[1], 1, 10) castable as xs:date]">
    <sch:let name="tot" value="xs:date(substring((netex:ValidBetween/netex:ToDate)[1], 1, 10))"/>
    <sch:let name="gemaakt" value="xs:date(substring((/netex:PublicationDelivery/netex:PublicationTimestamp)[1], 1, 10))"/>
    <sch:assert id="LOKET.geldigheid.vooruit" diagnostics="LOKET.geldigheid.vooruit" role="WARNING" test="$tot ge $gemaakt + xs:dayTimeDuration('P28D')">de geldigheid loopt tot <sch:value-of select="$tot"/>: dat is <sch:value-of select="days-from-duration($tot - $gemaakt)"/> dagen na de aanmaak van het bestand (<sch:value-of select="$gemaakt"/>), minder dan vier weken</sch:assert>
  </sch:rule>
  <sch:rule context="/netex:PublicationDelivery">
    <sch:let name="punten" value="//gml:pos/normalize-space(.)[matches(., '^[+-]?\d+\.\d+ [+-]?\d+\.\d+$')]"/>
    <sch:let name="paden" value="//gml:posList[count(tokenize(normalize-space(.), ' ')) ge 8][every $x in tokenize(normalize-space(.), ' ') satisfies matches($x, '^[+-]?\d+\.\d*0$')]"/>
    <sch:let name="lijnwaarden" value="distinct-values(//netex:Line/netex:Monitored/normalize-space(.))"/>
    <sch:let name="ritten" value="(//netex:ServiceJourney | //netex:TemplateServiceJourney)[count($lijnwaarden) = 1 and normalize-space((netex:Monitored)[1]) = $lijnwaarden]"/>
    <sch:assert id="LOKET.coordinaat.nullen.pos" diagnostics="LOKET.coordinaat.nullen" role="INFO" test="count($punten) lt 10 or exists($punten[not(matches(., '0 [^ ]*0$'))])">alle <sch:value-of select="count($punten)"/> punten (gml:pos) hebben coördinaten die op een 0 eindigen: de decimalen lijken met nullen aangevuld</sch:assert>
    <sch:assert id="LOKET.coordinaat.nullen.posList" diagnostics="LOKET.coordinaat.nullen" role="INFO" test="empty($paden)"><sch:value-of select="count($paden)"/> van de <sch:value-of select="count(//gml:posList)"/> vlakken en lijnen (gml:posList) hebben alleen coördinaten die op een 0 eindigen: de decimalen lijken met nullen aangevuld; de eerste staat in <sch:value-of select="($paden/ancestor::netex:*[@id])[last()]/@id"/></sch:assert>
    <sch:assert id="LOKET.monitored.dubbel" diagnostics="LOKET.monitored.dubbel" role="INFO" test="empty($ritten)"><sch:value-of select="count($ritten)"/> ritten herhalen Monitored='<sch:value-of select="$lijnwaarden"/>', de waarde die elke lijn in het bestand al heeft</sch:assert>
  </sch:rule>
</sch:pattern>
