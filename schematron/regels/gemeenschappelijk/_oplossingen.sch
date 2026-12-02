<?xml version="1.0" encoding="UTF-8"?>
<!-- De oplossing per regel: een korte aanwijzing hoe de melding te verhelpen is.
     Het id van een diagnostic is het id van de regel; de regel verwijst ernaar met diagnostics="<id>".
     Geen zelfstandig schema: gebruik schematron/nl-<versie>.sch. -->
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" queryBinding="xslt2">
  <sch:diagnostics>
    <sch:diagnostic id="NL.bestandsnaam.patroon">Geef het bestand een naam volgens NeTEx_&lt;vervoerder>_&lt;partitie>_&lt;jjjjmmdd>.xml, met de vervoerder zoals in de BISON-lijst van codespaces.</sch:diagnostic>
    <sch:diagnostic id="NL.codespace.standaard">Zet in het baseline-CompositeFrame een DefaultCodespaceRef naar de Codespace van de vervoerder en neem die Codespace op onder codespaces. De code moet in de BISON-lijst staan; vraag hem anders aan bij DOVA.</sch:diagnostic>
    <sch:diagnostic id="NL.bestandsnaam.vervoerder">Gebruik in de bestandsnaam dezelfde vervoerderscode als de Xmlns van de standaard-Codespace.</sch:diagnostic>
    <sch:diagnostic id="NL.baseline.aantal">Lever per bestand precies een CompositeFrame met TypeOfFrameRef NL:BISON:TypeOfFrame:NL_TT_BASELINE.</sch:diagnostic>
    <sch:diagnostic id="NL.baseline.voertuigframes">Lever voertuigen in een apart voertuigbestand (NeTEx_&lt;vervoerder>_vehicles_&lt;jjjjmmdd>.xml) en haal de voertuig-frames uit de dienstregeling.</sch:diagnostic>
    <sch:diagnostic id="NL.voertuigbestand.vervoerder">Geef het voertuigbestand een naam volgens NeTEx_&lt;vervoerder>_vehicles_&lt;jjjjmmdd>.xml en zet een DefaultCodespaceRef naar de Codespace van de vervoerder.</sch:diagnostic>
    <sch:diagnostic id="NL.voertuigbestand.frames.verplicht">Neem beide frames op: een ResourceFrame van het type NL_VEH_RESOURCE en een frame van het type NL_VEHICLES.</sch:diagnostic>
    <sch:diagnostic id="NL.voertuigbestand.frames.verboden">Haal de dienstregeling-frames uit het voertuigbestand en lever die in een dienstregelingbestand.</sch:diagnostic>
    <sch:diagnostic id="NL.bestemmingscode.aanwezig">Voeg aan de DestinationDisplay een PrivateCode met type="DestinationCode" toe.</sch:diagnostic>
    <sch:diagnostic id="NL.bestemmingscode.lengte">Kort de DestinationCode in tot hoogstens 10 tekens.</sch:diagnostic>
    <sch:diagnostic id="NL.bestemmingscode.uniek">Geef elke DestinationDisplay een eigen DestinationCode.</sch:diagnostic>
    <sch:diagnostic id="NL.bestemmingstekst.onbekend">Gebruik bij DestinationDisplayVariantType een van de lengtes die het profiel kent.</sch:diagnostic>
    <sch:diagnostic id="NL.bestemmingstekst.naam">Kort de tekst in tot de lengte die bij deze variant hoort.</sch:diagnostic>
    <sch:diagnostic id="NL.bestemmingstekst.via">Kort de via-tekst in tot de lengte die bij deze variant hoort.</sch:diagnostic>
    <sch:diagnostic id="NL.frames.ResourceFrame">Zet precies een ResourceFrame in het baseline-frame.</sch:diagnostic>
    <sch:diagnostic id="NL.frames.ServiceFrame">Zet precies een ServiceFrame in het baseline-frame.</sch:diagnostic>
    <sch:diagnostic id="NL.frames.ServiceCalendarFrame">Zet precies een ServiceCalendarFrame in het baseline-frame, met de dagtypen en de toewijzing aan datums.</sch:diagnostic>
    <sch:diagnostic id="NL.frames.TimetableFrame">Zet minstens een TimetableFrame in het baseline-frame.</sch:diagnostic>
    <sch:diagnostic id="NL.frames.InfrastructureFrame">Voeg de InfrastructureFrames samen tot een.</sch:diagnostic>
    <sch:diagnostic id="NL.frames.VehicleScheduleFrame">Voeg de VehicleScheduleFrames samen tot een.</sch:diagnostic>
    <sch:diagnostic id="NL.frames.GeneralFrame">Haal het GeneralFrame uit het baseline-frame.</sch:diagnostic>
    <sch:diagnostic id="NL.geldigheid.volgorde">Draai de begin- en einddatum van de geldigheid om of corrigeer de datum die fout is.</sch:diagnostic>
    <sch:diagnostic id="NL.geldigheid.verlopen">Lever een bestand waarvan de geldigheid in de toekomst eindigt, of pas de einddatum aan.</sch:diagnostic>
    <sch:diagnostic id="NL.haltecode.aanwezig">Voeg aan het ScheduledStopPoint een PrivateCode met type="UserStopCode" toe.</sch:diagnostic>
    <sch:diagnostic id="NL.haltecode.leeg">Vul de UserStopCode in.</sch:diagnostic>
    <sch:diagnostic id="NL.haltecode.uniek">Geef elk ScheduledStopPoint een eigen UserStopCode.</sch:diagnostic>
    <sch:diagnostic id="NL.haltekoppeling.aanwezig">Voeg voor dit ScheduledStopPoint een PassengerStopAssignment met een QuayRef naar de CHB-quay toe. Voor een flexgebied in een flexbestand volstaat een FlexibleStopAssignment.</sch:diagnostic>
    <sch:diagnostic id="NL.haltekoppeling.dubbel">Laat per ScheduledStopPoint een PassengerStopAssignment staan.</sch:diagnostic>
    <sch:diagnostic id="NL.timingpoint.haltecode">Voeg aan het TimingPoint een PrivateCode met type="UserStopCode" toe.</sch:diagnostic>
    <sch:diagnostic id="NL.quayref.leeg">Vul in de QuayRef het attribuut ref met het CHB-nummer, als NL:CHB:Quay:&lt;nummer>.</sch:diagnostic>
    <sch:diagnostic id="NL.quayref.formaat">Schrijf de QuayRef als NL:CHB:Quay:&lt;nummer>, met het quaynummer uit het CHB.</sch:diagnostic>
    <sch:diagnostic id="NL.quayref.chb">Controleer het quaynummer in het CHB. Bestaat de halte daar nog niet, laat de wegbeheerder hem dan eerst aanmaken.</sch:diagnostic>
    <sch:diagnostic id="NL.quayref.land">Gebruik in de QuayRef de landcode die het CHB voor deze quay geeft.</sch:diagnostic>
    <sch:diagnostic id="NL.lijn.planningnummer.aanwezig">Voeg aan de Line een PrivateCode met type="LinePlanningNumber" toe.</sch:diagnostic>
    <sch:diagnostic id="NL.lijn.publiccode">Voeg aan de Line een PublicCode toe: het lijnnummer dat de reiziger ziet.</sch:diagnostic>
    <sch:diagnostic id="NL.lijn.vetag.aanwezig">Voeg aan de Line een ExternalLineRef toe met het Vetag-nummer in ref.</sch:diagnostic>
    <sch:diagnostic id="NL.lijn.vetag.formaat">Vul als Vetag-nummer een getal van 1 tot 3 cijfers in.</sch:diagnostic>
    <sch:diagnostic id="NL.lijn.planningnummer.uniek">Geef elke Line een eigen LinePlanningNumber.</sch:diagnostic>
    <sch:diagnostic id="NL.lijngroep.lid">Neem de Line op als lid van een GroupOfLines.</sch:diagnostic>
    <sch:diagnostic id="NL.lijngroep.verwijzing">Verwijder de verwijzing uit de GroupOfLines of neem de lijn op in het bestand.</sch:diagnostic>
    <sch:diagnostic id="NL.lijn.concessiegebied">Verwijs in de ResponsibilitySet naar de TransportAdministrativeZone uit de DOVA-lijst en haal de eigen definitie uit het bestand.</sch:diagnostic>
    <sch:diagnostic id="NL.id.formaat">Schrijf het id als &lt;land>:&lt;codespace>:&lt;objecttype>:&lt;eigen deel>, bijvoorbeeld NL:ABC:Line:12.</sch:diagnostic>
    <sch:diagnostic id="NL.id.land">Laat het id met NL: beginnen.</sch:diagnostic>
    <sch:diagnostic id="NL.id.objecttype">Gebruik de elementnaam als derde deel van het id.</sch:diagnostic>
    <sch:diagnostic id="NL.rijtijden.aantal">Geef het TimeDemandType een rijtijd voor elke TimingLink van het ritpatroon, en niet meer dan dat.</sch:diagnostic>
    <sch:diagnostic id="NL.rijtijden.links">Laat het TimeDemandType naar dezelfde TimingLinks verwijzen als het ritpatroon.</sch:diagnostic>
    <sch:diagnostic id="NL.ritnummer">Gebruik als ritnummer (PrivateCode van de rit) een geheel getal onder 1.000.000.</sch:diagnostic>
    <sch:diagnostic id="NL.rit.dynamic-print">Pas Dynamic en Print aan tot een combinatie die het profiel toestaat.</sch:diagnostic>
    <sch:diagnostic id="NL.vasterit.route">Maak van deze rit een TemplateServiceJourney, of leg hem op een vaste Route.</sch:diagnostic>
    <sch:diagnostic id="NL.vasterit.lijn">Maak van deze rit een TemplateServiceJourney, of leg hem op een vaste Line.</sch:diagnostic>
    <sch:diagnostic id="NL.flexrit.patroon">Neem het ritpatroon en de route waar de TemplateServiceJourney naar verwijst op in het bestand.</sch:diagnostic>
    <sch:diagnostic id="NL.flexrit.route">Laat het ritpatroon van de TemplateServiceJourney naar een FlexibleRoute verwijzen.</sch:diagnostic>
    <sch:diagnostic id="NL.flexrit.lijn">Laat de TemplateServiceJourney naar een FlexibleLine verwijzen.</sch:diagnostic>
    <sch:diagnostic id="NL.route.lijn">Geef de Route een LineRef naar een lijn die in het bestand staat.</sch:diagnostic>
    <sch:diagnostic id="NL.routepunt.positie">Geef het RoutePoint een Location met gml:pos: twee getallen in het gebruikte coordinatenstelsel.</sch:diagnostic>
    <sch:diagnostic id="NL.duur">Schrijf de tijd als duur onder 24 uur, bijvoorbeeld PT5M30S.</sch:diagnostic>
    <sch:diagnostic id="NL.voorgedefinieerd.centraal">Haal de eigen definitie uit het bestand en verwijs naar de waarde uit de centrale lijst van BISON of DOVA.</sch:diagnostic>
    <sch:diagnostic id="NL.bestandsnaam.opbouw">Noem het bestand NeTEx_&lt;domein&gt;_&lt;partitie&gt;_&lt;publicatiedatum&gt;_&lt;ingangsdatum&gt;.xml.gz, met datums als jjjjmmdd. Zonder partities vul je bij partitie opnieuw het domein in.</sch:diagnostic>
    <sch:diagnostic id="NL.bestandsnaam.ingangsdatum">Zet in de bestandsnaam de FromDate uit ValidBetween van het CompositeFrame.</sch:diagnostic>
    <sch:diagnostic id="LOKET.telefoon.e164">Schrijf het nummer met landcode en zonder spaties, streepjes of haakjes, bijvoorbeeld +31881234567.</sch:diagnostic>
    <sch:diagnostic id="LOKET.capaciteit.som">Controleer de aantallen. Kunnen niet alle plaatsen tegelijk bezet zijn (een rolstoel neemt zitplaatsen in), dan kan het profiel dat niet uitdrukken: leg de keuze uit aan de afnemer of zet deze regel uit.</sch:diagnostic>
    <sch:diagnostic id="LOKET.geldigheid.vooruit">Lever een dienstregeling die minstens vier weken vooruit loopt.</sch:diagnostic>
    <sch:diagnostic id="LOKET.coordinaat.nullen">Schrijf een coördinaat met de decimalen die de bron geeft, zonder nullen erachter: extra nullen wekken de indruk van een nauwkeurigheid die er niet is.</sch:diagnostic>
    <sch:diagnostic id="LOKET.monitored.dubbel">Laat Monitored weg bij de rit: de waarde van de lijn geldt voor al haar ritten (profieldocument par. 4.9). Zet het alleen op een rit die afwijkt van de lijn.</sch:diagnostic>
  </sch:diagnostics>
</sch:schema>
