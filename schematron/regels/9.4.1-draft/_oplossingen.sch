<?xml version="1.0" encoding="UTF-8"?>
<!-- De oplossing per regel van 9.4.1. Het id van een diagnostic is het id van de regel. Geen zelfstandig schema. -->
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" queryBinding="xslt2">
  <sch:diagnostics>
    <sch:diagnostic id="NL941.frameversie">Geef elk frame dezelfde version als het CompositeFrame waar het in staat.</sch:diagnostic>
    <sch:diagnostic id="NL941.intern.version">Voeg aan de verwijzing het attribuut version toe met de versie van het object waarnaar je verwijst.</sch:diagnostic>
    <sch:diagnostic id="NL941.intern.versionRef">Gebruik version in plaats van versionRef voor een object dat in het bestand zelf staat.</sch:diagnostic>
    <sch:diagnostic id="NL941.extern.version">Vervang version door versionRef. Gebruik versionRef="any" als de versie van het externe object niet vaststaat.</sch:diagnostic>
    <sch:diagnostic id="NL941.extern.onbekend">Controleer de schrijfwijze en gebruik precies het id uit de centrale lijst.</sch:diagnostic>
    <sch:diagnostic id="NL941.afstand.volgorde">Maak MinimumTravelDistance kleiner dan MaximumTravelDistance (beide in meters).</sch:diagnostic>
    <sch:diagnostic id="NL941.afstand.positief">Geef de afstand in hele meters, groter dan 0, of laat het element weg.</sch:diagnostic>
    <sch:diagnostic id="NL941.ovtoets.factor">Gebruik een factor boven 1 (bijvoorbeeld 2.5: het ov duurt minstens 2,5 keer zo lang) of laat het element weg.</sch:diagnostic>
    <sch:diagnostic id="NL941.ovtoets.verschil">Schrijf de duur als bijvoorbeeld PT30M.</sch:diagnostic>
    <sch:diagnostic id="NL941.ovtoets.venster">Schrijf het venster als duur, bijvoorbeeld PT60M.</sch:diagnostic>
    <sch:diagnostic id="NL941.lijntype.haltes">Gebruik mixedFlexible als de lijn zowel haltes als vrije gebieden bedient.</sch:diagnostic>
    <sch:diagnostic id="NL941.lijntype.gebieden">Gebruik mixedFlexible als de lijn zowel haltes als vrije gebieden bedient, of fixedStopAreaWide als er alleen haltes zijn.</sch:diagnostic>
    <sch:diagnostic id="NL941.lijntype.gemengd">Gebruik fixedStopAreaWide (alleen haltes) of freeAreaAreaWide (alleen vrije gebieden).</sch:diagnostic>
    <sch:diagnostic id="NL941.lijntype.vast">Kies de waarde die bij de flexritten van de lijn past, of laat FlexibleLineType weg.</sch:diagnostic>
    <sch:diagnostic id="NL941.toegang.tegenstrijdig">Zet MobilityImpairedAccess en WheelchairAccess op waarden die bij elkaar passen.</sch:diagnostic>
    <sch:diagnostic id="NL941.lift.tegenstrijdig">Zet HasLiftOrRamp op true als het voertuig een rolstoellift heeft.</sch:diagnostic>
  </sch:diagnostics>
</sch:schema>
