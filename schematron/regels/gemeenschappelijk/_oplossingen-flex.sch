<?xml version="1.0" encoding="UTF-8"?>
<!-- De oplossing per flexregel. Het id van een diagnostic is het id van de regel. Geen zelfstandig schema. -->
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" queryBinding="xslt2">
  <sch:diagnostics>
    <sch:diagnostic id="FLEX.CompositeFrame.ValidBetween.C">Schrijf FromDate en ToDate als datum met T00:00:00, zonder tijdzone.</sch:diagnostic>
    <sch:diagnostic id="FLEX.CompositeFrame.FrameDefaults.B">Voeg een DefaultDataSourceRef toe die naar de DataSource in het ResourceFrame verwijst.</sch:diagnostic>
    <sch:diagnostic id="FLEX.CompositeFrame.FrameDefaults.C">Voeg een DefaultResponsibilitySetRef toe die naar de ResponsibilitySet van de concessie verwijst.</sch:diagnostic>
    <sch:diagnostic id="FLEX.CompositeFrame.FrameDefaults.C.zone">Geef die ResponsibilitySet een ResponsibilityRoleAssignment met een ResponsibleAreaRef naar de concessiezone.</sch:diagnostic>
    <sch:diagnostic id="FLEX.CompositeFrame.FrameDefaults.D">Zet DefaultLocale/TimeZone op Europe/Amsterdam.</sch:diagnostic>
    <sch:diagnostic id="FLEX.CompositeFrame.FrameDefaults.E">Zet DefaultLocationSystem op EPSG:4326 en lever alle coordinaten in WGS-84.</sch:diagnostic>
    <sch:diagnostic id="FLEX.CompositeFrame.FrameDefaults.F">Voeg DefaultSystemOfUnits met de waarde SiMetres toe aan de FrameDefaults.</sch:diagnostic>
    <sch:diagnostic id="FLEX.CompositeFrame.FrameDefaults.G">Voeg DefaultCurrency met de waarde EUR toe aan de FrameDefaults.</sch:diagnostic>
    <sch:diagnostic id="FLEX.CompositeFrame.FrameDefaults">Voeg FrameDefaults toe met codespace, databron, ResponsibilitySet, tijdzone, coordinatenstelsel, eenheden en valuta.</sch:diagnostic>
    <sch:diagnostic id="FLEX.CompositeFrame.frames.SiteFrame">Zet de FlexibleStopPlaces in precies een SiteFrame van het type NL_TT_SITE.</sch:diagnostic>
    <sch:diagnostic id="FLEX.ResourceFrame.OperationalContext.A">Vul VehicleMode met een van de waarden van het NL-profiel; voor flex meestal bus.</sch:diagnostic>
    <sch:diagnostic id="FLEX.ResourceFrame.OperationalContext.B">Kies een submode die bij de VehicleMode hoort; voor flex met een bus is dat demandAndResponseBus.</sch:diagnostic>
    <sch:diagnostic id="FLEX.ResourceFrame.PassengerCapacity.B">Maak TotalCapacity gelijk aan de som van zit- en staanplaatsen.</sch:diagnostic>
    <sch:diagnostic id="FLEX.Algemeen.Presentation">Schrijf Colour en TextColour als 6 tekens zonder #, bijvoorbeeld 801C7F.</sch:diagnostic>
    <sch:diagnostic id="FLEX.InfrastructureFrame.ActivationPoint.A">Voeg een PrivateCode met type="KarAddress" toe met het KAR-adres.</sch:diagnostic>
    <sch:diagnostic id="FLEX.Algemeen.Concessiegebonden-vervoer.A">Voeg aan de lijn een AuthorityRef toe naar de concessieverlener uit de DOVA-lijst (NL:DOVA:Authority:...).</sch:diagnostic>
    <sch:diagnostic id="FLEX.ServiceFrame.ServiceJourneyPattern.A">Beschrijf een flexrit als een patroon met een instappunt en een uitstappunt. Maak voor elke combinatie van gebieden of haltes een eigen patroon.</sch:diagnostic>
    <sch:diagnostic id="FLEX.ServiceFrame.StopPointInJourneyPattern.B">Zet bij het eerste punt ForAlighting op false. ForBoarding is true of ontbreekt.</sch:diagnostic>
    <sch:diagnostic id="FLEX.ServiceFrame.StopPointInJourneyPattern.C">Zet bij het laatste punt ForBoarding op false. ForAlighting is true of ontbreekt.</sch:diagnostic>
    <sch:diagnostic id="FLEX.ServiceFrame.TimingLink.A">Voeg aan beide verwijzingen het attribuut nameOfRefClass="ScheduledStopPoint" toe.</sch:diagnostic>
    <sch:diagnostic id="FLEX.TimetableFrame.NoticeAssignment.A">Neem minstens een ServiceJourney op in vehicleJourneys, of laat het lege TimetableFrame weg.</sch:diagnostic>
    <sch:diagnostic id="FLEX.TimetableFrame.AvailabilityCondition.A">Zet de ToDate op of na de FromDate.</sch:diagnostic>
    <sch:diagnostic id="FLEX.TimetableFrame.AvailabilityCondition.B">Geef ValidDayBits een positie per dag van de periode, de begin- en einddag meegeteld.</sch:diagnostic>
    <sch:diagnostic id="FLEX.TimetableFrame.ServiceJourney.B">Zorg dat twee AvailabilityConditions van dezelfde rit niet op dezelfde dag en hetzelfde tijdstip gelden: pas de ValidDayBits of de Timebands aan, of voeg de twee samen tot een.</sch:diagnostic>
    <sch:diagnostic id="FLEX.GML.pos.A">Schrijf de positie als twee getallen in graden met een spatie ertussen: eerst de breedtegraad, dan de lengtegraad.</sch:diagnostic>
    <sch:diagnostic id="FLEX.GML.pos.volgorde">Zet de breedtegraad (rond 51 tot 53) vooraan en de lengtegraad (rond 3 tot 7) erachter.</sch:diagnostic>
    <sch:diagnostic id="FLEX.GML.posList.A">Schrijf het pad als een even aantal getallen met spaties ertussen: per punt eerst de breedtegraad, dan de lengtegraad.</sch:diagnostic>
    <sch:diagnostic id="FLEX.GML.posList.volgorde">Zet per punt de breedtegraad (rond 51 tot 53) vooraan en de lengtegraad (rond 3 tot 7) erachter.</sch:diagnostic>
    <sch:diagnostic id="FLEX.Algemeen.Elementidentificatie.A.version">Gebruik een geheel getal als versie, bijvoorbeeld het volgnummer of de datum van de export.</sch:diagnostic>
    <sch:diagnostic id="FLEX.aanvullend.zelfde-punt">Laat het ritpatroon verwijzen naar het ScheduledStopPoint van het flexgebied, of gebruik twee verschillende haltes.</sch:diagnostic>
    <sch:diagnostic id="FLEX.aanvullend.hele-dag">Voeg een Timeband met de begin- en eindtijd van de dienst toe, tenzij de dienst echt dag en nacht rijdt.</sch:diagnostic>
    <sch:diagnostic id="FLEX.aanvullend.reserveren">Neem bij de lijn een BookingArrangement op met hoe en wanneer de reiziger reserveert.</sch:diagnostic>
    <sch:diagnostic id="FLEX.aanvullend.reserveertekst">Vul BookingNote met een korte tekst voor de reiziger, bijvoorbeeld hoe en waar te reserveren.</sch:diagnostic>
    <sch:diagnostic id="FLEX.aanvullend.reserveerlink">Vul BookingUrl met de pagina of app waar de reiziger kan reserveren.</sch:diagnostic>
  </sch:diagnostics>
</sch:schema>
