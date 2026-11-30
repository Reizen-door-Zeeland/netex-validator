<?xml version="1.0" encoding="UTF-8"?>
<!-- GEGENEREERD door schematron/tools/xsd2sch.py uit de NL XSD's 9.3.0, 9.4.0, 9.4.1-draft: niet met de hand wijzigen.
     waarden: waarden van elementen: enumeraties, patronen, lengtes, datatypen, vaste waarden.
     Bereik: alle versies (9.3.0, 9.4.0, 9.4.1-draft). Geen zelfstandig schema: gebruik schematron/nl-<versie>.sch. -->
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" queryBinding="xslt2">
  <sch:pattern id="XSD.waarden.alle">
    <sch:rule context="netex:DeadRun/netex:Monitored">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:boolean"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:GroupOfLines/netex:GroupOfLinesType">
      <sch:assert id="XSD.GroupOfLinesTypeEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) = ('marketing', 'administrative', 'scheduling', 'control', 'tariff', 'other'))"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: marketing, administrative, scheduling, control, tariff, other)</sch:assert>
      <sch:assert id="XSD.GroupOfLinesTypeEnumeration.vast" diagnostics="opl.vast" test="string(.) = '' or normalize-space(.) = 'scheduling'"><sch:name/> moet de vaste waarde 'scheduling' hebben (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Line/netex:Monitored">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:boolean"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Network/netex:GroupOfLinesType">
      <sch:assert id="XSD.GroupOfLinesTypeEnumeration.waarde" diagnostics="opl.waarde" test="normalize-space(.) = ('marketing', 'administrative', 'scheduling', 'control', 'tariff', 'other')"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: marketing, administrative, scheduling, control, tariff, other)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourney/netex:Monitored">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:boolean"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimetableFrame/netex:Monitored">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:boolean)"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:AlightingUse">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:boolean"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BoardingHeight">
      <sch:assert id="XSD.LengthType.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:decimal"><sch:name/> moet van het type xs:decimal zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BoardingUse">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:boolean"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BookWhen">
      <sch:assert id="XSD.PurchaseWhenEnumeration.waarde" diagnostics="opl.waarde" test="normalize-space(.) = ('advanceOnly', 'untilPreviousDay', 'dayOfTravelOnly', 'advanceAndDayOfTravel', 'timeOfTravelOnly', 'subscriptionChargeMoment', 'other')"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: advanceOnly, untilPreviousDay, dayOfTravelOnly, advanceAndDayOfTravel, timeOfTravelOnly, subscriptionChargeMoment, other)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BookingAccess">
      <sch:assert id="XSD.BookingAccessEnumeration.waarde" diagnostics="opl.waarde" test="normalize-space(.) = ('public', 'authorisedPublic', 'staff', 'other')"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: public, authorisedPublic, staff, other)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BookingUrl">
      <sch:assert id="XSD.websiteURI.waarde" diagnostics="opl.waarde" test="matches(., '^(?:(http|HTTP|https|HTTPS)://.+)$')"><sch:name/> voldoet niet aan het patroon (http|HTTP|https|HTTPS)://.+ (gevonden: '<sch:value-of select="."/>')</sch:assert>
      <sch:assert id="XSD.websiteURI.waarde" diagnostics="opl.waarde" test="string-length(.) &lt;= 1024"><sch:name/>: lengte moet &lt;= 1024 zijn</sch:assert>
      <sch:assert id="XSD.websiteURI.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:anyURI"><sch:name/> moet van het type xs:anyURI zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BusSubmode">
      <sch:assert id="XSD.BusSubmodeEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) = ('unknown', 'undefined', 'localBus', 'regionalBus', 'expressBus', 'nightBus', 'postBus', 'specialNeedsBus', 'mobilityBus', 'mobilityBusForRegisteredDisabled', 'sightseeingBus', 'shuttleBus', 'highFrequencyBus', 'dedicatedLaneBus', 'schoolBus', 'schoolAndPublicServiceBus', 'railReplacementBus', 'demandAndResponseBus', 'airportLinkBus'))"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: unknown, undefined, localBus, regionalBus, expressBus, nightBus, postBus, specialNeedsBus, mobilityBus, mobilityBusForRegisteredDisabled, sightseeingBus, shuttleBus ...)</sch:assert>
      <sch:assert id="XSD.BusSubmodeEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:NMTOKEN)"><sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BuyWhen">
      <sch:assert id="XSD.PurchaseMomentListOfEnumerations.waarde" diagnostics="opl.waarde" test="every $t in tokenize(normalize-space(.), ' ')[.] satisfies (normalize-space($t) = ('onReservation', 'inAdvance', 'inAdvanceOnly', 'beforeBoarding', 'beforeBoardingOnly', 'onBoarding', 'onBoardingOnly', 'afterBoarding', 'onCheckIn', 'onCheckOut', 'subscriptionOnly', 'other'))">elke waarde in <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: onReservation, inAdvance, inAdvanceOnly, beforeBoarding, beforeBoardingOnly, onBoarding, onBoardingOnly, afterBoarding, onCheckIn, onCheckOut, subscriptionOnly, other)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:CoachSubmode">
      <sch:assert id="XSD.CoachSubmodeEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) = ('unknown', 'undefined', 'internationalCoach', 'nationalCoach', 'shuttleCoach', 'regionalCoach', 'specialCoach', 'schoolCoach', 'sightseeingCoach', 'touristCoach', 'commuterCoach'))"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: unknown, undefined, internationalCoach, nationalCoach, shuttleCoach, regionalCoach, specialCoach, schoolCoach, sightseeingCoach, touristCoach, commuterCoach)</sch:assert>
      <sch:assert id="XSD.CoachSubmodeEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:NMTOKEN)"><sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Colour">
      <sch:assert id="XSD.ColourValueType.waarde" diagnostics="opl.waarde" test="string-length(.) &lt;= 6"><sch:name/>: lengte moet &lt;= 6 zijn</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Crowding">
      <sch:assert id="XSD.CrowdingEnumeration.waarde" diagnostics="opl.waarde" test="normalize-space(.) = ('veryQuiet', 'quiet', 'normal', 'busy', 'veryBusy')"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: veryQuiet, quiet, normal, busy, veryBusy)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Date">
      <sch:assert id="XSD.date.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:date"><sch:name/> moet van het type xs:date zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DayEvent">
      <sch:assert id="XSD.DayEventEnumeration.waarde" diagnostics="opl.waarde" test="normalize-space(.) = ('anyDay', 'normalDay', 'marketDay', 'matchDay', 'eventDay')"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: anyDay, normalDay, marketDay, matchDay, eventDay)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DaysOfWeek">
      <sch:assert id="XSD.DaysOfWeekListOfEnumerations.waarde" diagnostics="opl.waarde" test="string(.) = '' or (every $t in tokenize(normalize-space(.), ' ')[.] satisfies (normalize-space($t) = ('Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday', 'Everyday', 'Weekdays', 'Weekend', 'none')))">elke waarde in <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday, Everyday, Weekdays, Weekend, none)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DeadRunType">
      <sch:assert id="XSD.DeadRunTypeEnumeration.waarde" diagnostics="opl.waarde" test="normalize-space(.) = ('garageRunOut', 'garageRunIn', 'turningManoeuvre', 'other')"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: garageRunOut, garageRunIn, turningManoeuvre, other)</sch:assert>
      <sch:assert id="XSD.DeadRunTypeEnumeration.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:NMTOKEN"><sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultCurrency">
      <sch:assert id="XSD.CurrencyType.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:NMTOKEN)"><sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
      <sch:assert id="XSD.CurrencyType.vast" diagnostics="opl.vast" test="string(.) = '' or normalize-space(.) = 'EUR'"><sch:name/> moet de vaste waarde 'EUR' hebben (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultLanguage">
      <sch:assert id="XSD.language.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:language)"><sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
      <sch:assert id="XSD.language.vast" diagnostics="opl.vast" test="string(.) = '' or normalize-space(.) = 'nl'"><sch:name/> moet de vaste waarde 'nl' hebben (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultSystemOfUnits">
      <sch:assert id="XSD.SystemOfUnits.vast" diagnostics="opl.vast" test="string(.) = '' or normalize-space(.) = 'SiMetres'"><sch:name/> moet de vaste waarde 'SiMetres' hebben (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DepartureDayOffset">
      <sch:assert id="XSD.integer.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:integer)"><sch:name/> moet van het type xs:integer zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DepartureTime">
      <sch:assert id="XSD.time.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:time"><sch:name/> moet van het type xs:time zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DestinationDisplayVariantMediaType">
      <sch:assert id="XSD.DeliveryVariantTypeEnumeration.waarde" diagnostics="opl.waarde" test="normalize-space(.) = ('any', 'printed', 'textToSpeech', 'recordedAnnouncement', 'web', 'mobile', 'other')"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: any, printed, textToSpeech, recordedAnnouncement, web, mobile, other)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DirectionType">
      <sch:assert id="XSD.DirectionTypeEnumeration.waarde" diagnostics="opl.waarde" test="normalize-space(.) = ('inbound', 'outbound', 'clockwise', 'anticlockwise')"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: inbound, outbound, clockwise, anticlockwise)</sch:assert>
      <sch:assert id="XSD.DirectionTypeEnumeration.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:NMTOKEN"><sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Distance">
      <sch:assert id="XSD.decimal.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:decimal"><sch:name/> moet van het type xs:decimal zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DistanceFromStart">
      <sch:assert id="XSD.decimal.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:decimal"><sch:name/> moet van het type xs:decimal zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Dynamic">
      <sch:assert id="XSD.DynamicAdvertisementEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) = ('always', 'never', 'onlyIfOrdered', 'onlyIfSignedOn'))"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: always, never, onlyIfOrdered, onlyIfSignedOn)</sch:assert>
      <sch:assert id="XSD.DynamicAdvertisementEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:NMTOKEN)"><sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:EndTime">
      <sch:assert id="XSD.time.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:time"><sch:name/> moet van het type xs:time zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:EndTimeDayOffset">
      <sch:assert id="XSD.integer.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:integer)"><sch:name/> moet van het type xs:integer zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:EscalatorFreeAccess">
      <sch:assert id="XSD.LimitationStatusEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) = ('true', 'false', 'unknown', 'partial'))"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: true, false, unknown, partial)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FareClass">
      <sch:assert id="XSD.FareClassEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) = ('unknown', 'firstClass', 'secondClass', 'thirdClass', 'preferente', 'premiumClass', 'businessClass', 'standardClass', 'turista', 'economyClass', 'any'))"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: unknown, firstClass, secondClass, thirdClass, preferente, premiumClass, businessClass, standardClass, turista, economyClass, any)</sch:assert>
      <sch:assert id="XSD.FareClassEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:NMTOKEN)"><sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FinishingDuration">
      <sch:assert id="XSD.duration.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:duration"><sch:name/> moet van het type xs:duration zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FirstAxleHeight">
      <sch:assert id="XSD.LengthType.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:decimal"><sch:name/> moet van het type xs:decimal zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FirstDayOffset">
      <sch:assert id="XSD.integer.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:integer)"><sch:name/> moet van het type xs:integer zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FirstDepartureTime">
      <sch:assert id="XSD.time.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:time"><sch:name/> moet van het type xs:time zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleLineType">
      <sch:assert id="XSD.FlexibleLineTypeEnumeration.waarde" diagnostics="opl.waarde" test="normalize-space(.) = ('corridorService', 'mainRouteWithFlexibleEnds', 'flexibleAreasOnly', 'hailAndRideSections', 'fixedStopAreaWide', 'freeAreaAreaWide', 'mixedFlexible', 'mixedFlexibleAndFixed', 'fixed', 'other')"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: corridorService, mainRouteWithFlexibleEnds, flexibleAreasOnly, hailAndRideSections, fixedStopAreaWide, freeAreaAreaWide, mixedFlexible, mixedFlexibleAndFixed, fixed, other)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleRouteType">
      <sch:assert id="XSD.FlexibleRouteTypeEnumeration.waarde" diagnostics="opl.waarde" test="normalize-space(.) = ('flexibleAreasOnly', 'hailAndRideSections', 'mixed', 'fixed', 'other')"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: flexibleAreasOnly, hailAndRideSections, mixed, fixed, other)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleServiceType">
      <sch:assert id="XSD.FlexibleServiceTypeEnumeration.waarde" diagnostics="opl.waarde" test="normalize-space(.) = ('dynamicPassingTimes', 'fixedHeadwayFrequency', 'fixedPassingTimes', 'notFlexible', 'other')"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: dynamicPassingTimes, fixedHeadwayFrequency, fixedPassingTimes, notFlexible, other)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ForAlighting">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:boolean)"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ForBoarding">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:boolean)"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FromDate">
      <sch:assert id="XSD.dateTime.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:dateTime"><sch:name/> moet van het type xs:dateTime zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FuelType">
      <sch:assert id="XSD.FuelTypeEnumeration.waarde" diagnostics="opl.waarde" test="normalize-space(.) = ('petrol', 'diesel', 'naturalGas', 'biodiesel', 'electricity', 'hydrogen', 'other')"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: petrol, diesel, naturalGas, biodiesel, electricity, hydrogen, other)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:GapToPlatform">
      <sch:assert id="XSD.LengthType.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:decimal"><sch:name/> moet van het type xs:decimal zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Guaranteed">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:boolean"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:HasHoist">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:boolean"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:HasLiftOrRamp">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:boolean"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Height">
      <sch:assert id="XSD.LengthType.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:decimal"><sch:name/> moet van het type xs:decimal zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:HolidayTypes">
      <sch:assert id="XSD.HolidayTypesListOfEnumerations.waarde" diagnostics="opl.waarde" test="string(.) = '' or (every $t in tokenize(normalize-space(.), ' ')[.] satisfies (normalize-space($t) = ('AnyDay', 'WorkingDay', 'SchoolDay', 'NotHoliday', 'NotWorkingDay', 'NotSchoolDay', 'AnyHoliday', 'LocalHoliday', 'RegionalHoliday', 'NationalHoliday', 'HolidayDisplacementDay', 'EveOfHoliday')))">elke waarde in <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: AnyDay, WorkingDay, SchoolDay, NotHoliday, NotWorkingDay, NotSchoolDay, AnyHoliday, LocalHoliday, RegionalHoliday, NationalHoliday, HolidayDisplacementDay, EveOfHoliday)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Image">
      <sch:assert id="XSD.imageURI.waarde" diagnostics="opl.waarde" test="matches(., '^(?:(http|HTTP|https|HTTPS|ftp|FTP)://.+\.(jpg|JPG|jpeg|JPEG|gif|GIF|png|PNG|svg|SVG))$')"><sch:name/> voldoet niet aan het patroon (http|HTTP|https|HTTPS|ftp|FTP)://.+\.(jpg|JPG|jpeg|JPEG|gif|GIF|png|PNG|svg|SVG) (gevonden: '<sch:value-of select="."/>')</sch:assert>
      <sch:assert id="XSD.imageURI.waarde" diagnostics="opl.waarde" test="string-length(.) &lt;= 1024"><sch:name/>: lengte moet &lt;= 1024 zijn</sch:assert>
      <sch:assert id="XSD.imageURI.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:anyURI"><sch:name/> moet van het type xs:anyURI zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:InfoLink">
      <sch:assert id="XSD.iconURI.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:anyURI"><sch:name/> moet van het type xs:anyURI zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:IsAvailable">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:boolean)"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:IsWaitPoint">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:boolean)"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Language">
      <sch:assert id="XSD.language.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:language"><sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:LanguageUse">
      <sch:assert id="XSD.NMTOKEN.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:NMTOKEN)"><sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
      <sch:assert id="XSD.NMTOKEN.vast" diagnostics="opl.vast" test="string(.) = '' or normalize-space(.) = 'allUses'"><sch:name/> moet de vaste waarde 'allUses' hebben (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:LastDayOffset">
      <sch:assert id="XSD.integer.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:integer)"><sch:name/> moet van het type xs:integer zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:LastDepartureTime">
      <sch:assert id="XSD.time.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:time"><sch:name/> moet van het type xs:time zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:LatestBookingTime">
      <sch:assert id="XSD.time.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:time"><sch:name/> moet van het type xs:time zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Layover">
      <sch:assert id="XSD.duration.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:duration"><sch:name/> moet van het type xs:duration zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Length">
      <sch:assert id="XSD.LengthType.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:decimal"><sch:name/> moet van het type xs:decimal zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:LiftFreeAccess">
      <sch:assert id="XSD.LimitationStatusEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) = ('true', 'false', 'unknown', 'partial'))"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: true, false, unknown, partial)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:LowFloor">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:boolean"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MaxLength">
      <sch:assert id="XSD.NMTOKEN.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:NMTOKEN"><sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MaximumHeadwayInterval">
      <sch:assert id="XSD.duration.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:duration"><sch:name/> moet van het type xs:duration zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MaximumRange">
      <sch:assert id="XSD.DistanceType.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:decimal"><sch:name/> moet van het type xs:decimal zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MaximumVelocity">
      <sch:assert id="XSD.SpeedType.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:decimal"><sch:name/> moet van het type xs:decimal zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MayBeSkipped">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:boolean"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MetroSubmode">
      <sch:assert id="XSD.MetroSubmodeEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) = ('unknown', 'undefined', 'metro', 'tube', 'urbanRailway'))"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: unknown, undefined, metro, tube, urbanRailway)</sch:assert>
      <sch:assert id="XSD.MetroSubmodeEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:NMTOKEN)"><sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MinimumBookingPeriod">
      <sch:assert id="XSD.duration.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:duration"><sch:name/> moet van het type xs:duration zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MinimumHeadwayInterval">
      <sch:assert id="XSD.duration.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:duration"><sch:name/> moet van het type xs:duration zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MobilityFacilityList">
      <sch:assert id="XSD.MobilityFacilityList.waarde" diagnostics="opl.waarde" test="every $t in tokenize(normalize-space(.), ' ')[.] satisfies (normalize-space($t) = ('unknown', 'lowFloor', 'stepFreeAccess', 'suitableForWheelchairs', 'suitableForHeaviliyDisabled', 'boardingAssistance', 'onboardAssistance', 'unaccompaniedMinorAssistance', 'tactilePlatformEdges', 'tactileGuidingStrips'))">elke waarde in <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: unknown, lowFloor, stepFreeAccess, suitableForWheelchairs, suitableForHeaviliyDisabled, boardingAssistance, onboardAssistance, unaccompaniedMinorAssistance, tactilePlatformEdges, tactileGuidingStrips)</sch:assert>
      <sch:assert id="XSD.MobilityFacilityList.waarde" diagnostics="opl.waarde" test="every $t in tokenize(normalize-space(.), ' ')[.] satisfies (normalize-space($t) castable as xs:NMTOKEN)">elke waarde in <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MobilityImpairedAccess">
      <sch:assert id="XSD.LimitationStatusEnumeration.waarde" diagnostics="opl.waarde" test="normalize-space(.) = ('true', 'false', 'unknown', 'partial')"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: true, false, unknown, partial)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ParticipantRef">
      <sch:assert id="XSD.NMTOKEN.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:NMTOKEN"><sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PassengerCommsFacilityList">
      <sch:assert id="XSD.PassengerCommsFacilityList.waarde" diagnostics="opl.waarde" test="every $t in tokenize(normalize-space(.), ' ')[.] satisfies (normalize-space($t) = ('unknown', 'freeWifi', 'publicWifi', 'powerSupplySockets', 'telephone', 'audioEntertainment', 'videoEntertainment', 'businessServices', 'internet', 'postOffice', 'postBox'))">elke waarde in <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: unknown, freeWifi, publicWifi, powerSupplySockets, telephone, audioEntertainment, videoEntertainment, businessServices, internet, postOffice, postBox)</sch:assert>
      <sch:assert id="XSD.PassengerCommsFacilityList.waarde" diagnostics="opl.waarde" test="every $t in tokenize(normalize-space(.), ' ')[.] satisfies (normalize-space($t) castable as xs:NMTOKEN)">elke waarde in <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PointStandingForAZone">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:boolean"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PreparationDuration">
      <sch:assert id="XSD.duration.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:duration"><sch:name/> moet van het type xs:duration zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Print">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:boolean)"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PropulsionType">
      <sch:assert id="XSD.PropulsionTypeEnumeration.waarde" diagnostics="opl.waarde" test="normalize-space(.) = ('combustion', 'electric', 'electricAssist', 'hybrid', 'human', 'other')"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: combustion, electric, electricAssist, hybrid, human, other)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PublicationTimestamp">
      <sch:assert id="XSD.dateTime.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:dateTime"><sch:name/> moet van het type xs:dateTime zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PushchairCapacity">
      <sch:assert id="XSD.nonNegativeInteger.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:nonNegativeInteger"><sch:name/> moet van het type xs:nonNegativeInteger zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RailSubmode">
      <sch:assert id="XSD.RailSubmodeEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) = ('unknown', 'local', 'highSpeedRail', 'suburbanRailway', 'regionalRail', 'interregionalRail', 'longDistance', 'international', 'sleeperRailService', 'nightRail', 'carTransportRailService', 'touristRailway', 'airportLinkRail', 'railShuttle', 'replacementRailService', 'specialTrain', 'crossCountryRail', 'rackAndPinionRailway'))"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: unknown, local, highSpeedRail, suburbanRailway, regionalRail, interregionalRail, longDistance, international, sleeperRailService, nightRail, carTransportRailService, touristRailway ...)</sch:assert>
      <sch:assert id="XSD.RailSubmodeEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:NMTOKEN)"><sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ReversingDirection">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:boolean)"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RunTime">
      <sch:assert id="XSD.duration.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:duration"><sch:name/> moet van het type xs:duration zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SanitaryFacilityList">
      <sch:assert id="XSD.SanitaryFacilityList.waarde" diagnostics="opl.waarde" test="every $t in tokenize(normalize-space(.), ' ')[.] satisfies (normalize-space($t) = ('none', 'toilet', 'wheelchairAccessToilet', 'wheelChairAccessToilet', 'shower', 'washingAndChangeFacilities', 'babyChange', 'wheelchairBabyChange', 'shoeShiner', 'other'))">elke waarde in <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: none, toilet, wheelchairAccessToilet, wheelChairAccessToilet, shower, washingAndChangeFacilities, babyChange, wheelchairBabyChange, shoeShiner, other)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ScheduledHeadwayInterval">
      <sch:assert id="XSD.duration.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:duration"><sch:name/> moet van het type xs:duration zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Seasons">
      <sch:assert id="XSD.SeasonsListOfEnumerations.waarde" diagnostics="opl.waarde" test="string(.) = '' or (every $t in tokenize(normalize-space(.), ' ')[.] satisfies (normalize-space($t) = ('Spring', 'Summer', 'Autumn', 'Winter', 'Perennially')))">elke waarde in <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: Spring, Summer, Autumn, Winter, Perennially)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SeatingCapacity">
      <sch:assert id="XSD.nonNegativeInteger.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:nonNegativeInteger"><sch:name/> moet van het type xs:nonNegativeInteger zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SelfPropelled">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:boolean)"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SpecialPlaceCapacity">
      <sch:assert id="XSD.nonNegativeInteger.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:nonNegativeInteger"><sch:name/> moet van het type xs:nonNegativeInteger zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StakeholderRoleType">
      <sch:assert id="XSD.StakeholderRoleTypeListOfEnumerations.waarde" diagnostics="opl.waarde" test="every $t in tokenize(normalize-space(.), ' ')[.] satisfies (normalize-space($t) = ('planning', 'operation', 'control', 'reservation', 'entityLegalOwnership', 'fareManagement', 'financing', 'securityManagement', 'customerService', 'dataRegistrar', 'tenant', 'facilityManagement', 'lessor', 'other'))">elke waarde in <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: planning, operation, control, reservation, entityLegalOwnership, fareManagement, financing, securityManagement, customerService, dataRegistrar, tenant, facilityManagement ...)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StandingCapacity">
      <sch:assert id="XSD.nonNegativeInteger.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:nonNegativeInteger"><sch:name/> moet van het type xs:nonNegativeInteger zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StartTime">
      <sch:assert id="XSD.time.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:time"><sch:name/> moet van het type xs:time zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StartTimeDayOffset">
      <sch:assert id="XSD.integer.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:integer)"><sch:name/> moet van het type xs:integer zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StaySeated">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:boolean"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StepFreeAccess">
      <sch:assert id="XSD.LimitationStatusEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) = ('true', 'false', 'unknown', 'partial'))"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: true, false, unknown, partial)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SummerTimeZoneOffset">
      <sch:assert id="XSD.decimal.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:decimal)"><sch:name/> moet van het type xs:decimal zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TextColour">
      <sch:assert id="XSD.ColourValueType.waarde" diagnostics="opl.waarde" test="string-length(.) &lt;= 6"><sch:name/>: lengte moet &lt;= 6 zijn</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TicketingServiceFacilityList">
      <sch:assert id="XSD.TicketingServiceFacilityList.waarde" diagnostics="opl.waarde" test="every $t in tokenize(normalize-space(.), ' ')[.] satisfies (normalize-space($t) = ('purchase', 'collection', 'cardTopUp', 'reservations', 'exchange', 'refund', 'renewal', 'excessFares', 'other', 'all'))">elke waarde in <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: purchase, collection, cardTopUp, reservations, exchange, refund, renewal, excessFares, other, all)</sch:assert>
      <sch:assert id="XSD.TicketingServiceFacilityList.waarde" diagnostics="opl.waarde" test="every $t in tokenize(normalize-space(.), ' ')[.] satisfies (normalize-space($t) castable as xs:NMTOKEN)">elke waarde in <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Tides">
      <sch:assert id="XSD.TidesListOfEnumerations.waarde" diagnostics="opl.waarde" test="string(.) = '' or (every $t in tokenize(normalize-space(.), ' ')[.] satisfies (normalize-space($t) = ('HighTide', 'LowTide', 'NeapTide', 'AllTides')))">elke waarde in <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: HighTide, LowTide, NeapTide, AllTides)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimeZone">
      <sch:assert id="XSD.normalizedString.vast" diagnostics="opl.vast" test="string(.) = '' or normalize-space(.) = 'Europe/Amsterdam'"><sch:name/> moet de vaste waarde 'Europe/Amsterdam' hebben (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimeZoneOffset">
      <sch:assert id="XSD.decimal.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:decimal)"><sch:name/> moet van het type xs:decimal zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ToDate">
      <sch:assert id="XSD.dateTime.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:dateTime"><sch:name/> moet van het type xs:dateTime zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TotalCapacity">
      <sch:assert id="XSD.nonNegativeInteger.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:nonNegativeInteger"><sch:name/> moet van het type xs:nonNegativeInteger zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TramSubmode">
      <sch:assert id="XSD.TramSubmodeEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) = ('unknown', 'undefined', 'cityTram', 'localTram', 'regionalTram', 'sightseeingTram', 'shuttleTram', 'trainTram'))"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: unknown, undefined, cityTram, localTram, regionalTram, sightseeingTram, shuttleTram, trainTram)</sch:assert>
      <sch:assert id="XSD.TramSubmodeEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:NMTOKEN)"><sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TransportMode">
      <sch:assert id="XSD.TransportmodeEnum.waarde" diagnostics="opl.waarde" test="normalize-space(.) = ('bus', 'tram', 'rail', 'metro', 'water', 'all', 'unknown')"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: bus, tram, rail, metro, water, all, unknown)</sch:assert>
      <sch:assert id="XSD.TransportmodeEnum.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:NMTOKEN"><sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Url">
      <sch:assert id="XSD.websiteURI.waarde" diagnostics="opl.waarde" test="matches(., '^(?:(http|HTTP|https|HTTPS)://.+)$')"><sch:name/> voldoet niet aan het patroon (http|HTTP|https|HTTPS)://.+ (gevonden: '<sch:value-of select="."/>')</sch:assert>
      <sch:assert id="XSD.websiteURI.waarde" diagnostics="opl.waarde" test="string-length(.) &lt;= 1024"><sch:name/>: lengte moet &lt;= 1024 zijn</sch:assert>
      <sch:assert id="XSD.websiteURI.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:anyURI"><sch:name/> moet van het type xs:anyURI zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ValidDayBits">
      <sch:assert id="XSD.ValidDayBits.waarde" diagnostics="opl.waarde" test="matches(., '^(?:[0-1]+)$')"><sch:name/> voldoet niet aan het patroon [0-1]+ (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:VehicleAccessFacilityList">
      <sch:assert id="XSD.VehicleAccessFacilityList.waarde" diagnostics="opl.waarde" test="every $t in tokenize(normalize-space(.), ' ')[.] satisfies (normalize-space($t) = ('unknown', 'wheelchairLift', 'manualRamp', 'automaticRamp', 'steps', 'slidingStep', 'narrowEntrance', 'validator'))">elke waarde in <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: unknown, wheelchairLift, manualRamp, automaticRamp, steps, slidingStep, narrowEntrance, validator)</sch:assert>
      <sch:assert id="XSD.VehicleAccessFacilityList.waarde" diagnostics="opl.waarde" test="every $t in tokenize(normalize-space(.), ' ')[.] satisfies (normalize-space($t) castable as xs:NMTOKEN)">elke waarde in <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:VehicleMode">
      <sch:assert id="XSD.TransportmodeEnum.waarde" diagnostics="opl.waarde" test="normalize-space(.) = ('bus', 'tram', 'rail', 'metro', 'water', 'all', 'unknown')"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: bus, tram, rail, metro, water, all, unknown)</sch:assert>
      <sch:assert id="XSD.TransportmodeEnum.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:NMTOKEN"><sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ViaOrder">
      <sch:assert id="XSD.nonNegativeInteger.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:nonNegativeInteger"><sch:name/> moet van het type xs:nonNegativeInteger zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:WaitTime">
      <sch:assert id="XSD.duration.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:duration"><sch:name/> moet van het type xs:duration zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:WaterSubmode">
      <sch:assert id="XSD.WaterSubmodeEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) = ('unknown', 'undefined', 'internationalCarFerry', 'nationalCarFerry', 'regionalCarFerry', 'localCarFerry', 'internationalPassengerFerry', 'nationalPassengerFerry', 'regionalPassengerFerry', 'localPassengerFerry', 'postBoat', 'trainFerry', 'roadFerryLink', 'airportBoatLink', 'highSpeedVehicleService', 'highSpeedPassengerService', 'sightseeingService', 'schoolBoat', 'cableFerry', 'riverBus', 'scheduledFerry', 'shuttleFerryService'))"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: unknown, undefined, internationalCarFerry, nationalCarFerry, regionalCarFerry, localCarFerry, internationalPassengerFerry, nationalPassengerFerry, regionalPassengerFerry, localPassengerFerry, postBoat, trainFerry ...)</sch:assert>
      <sch:assert id="XSD.WaterSubmodeEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) castable as xs:NMTOKEN)"><sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:WeeksOfMonth">
      <sch:assert id="XSD.WeeksOfMonthListOfEnumerations.waarde" diagnostics="opl.waarde" test="string(.) = '' or (every $t in tokenize(normalize-space(.), ' ')[.] satisfies (normalize-space($t) = ('1', '2', '3', '4', '5', 'EveryWeek')))">elke waarde in <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: 1, 2, 3, 4, 5, EveryWeek)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Weight">
      <sch:assert id="XSD.WeightType.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:decimal"><sch:name/> moet van het type xs:decimal zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:WheelchairAccess">
      <sch:assert id="XSD.LimitationStatusEnumeration.waarde" diagnostics="opl.waarde" test="string(.) = '' or (normalize-space(.) = ('true', 'false', 'unknown', 'partial'))"><sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="."/>' (toegestaan: true, false, unknown, partial)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:WheelchairPlaceCapacity">
      <sch:assert id="XSD.nonNegativeInteger.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:nonNegativeInteger"><sch:name/> moet van het type xs:nonNegativeInteger zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Width">
      <sch:assert id="XSD.LengthType.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:decimal"><sch:name/> moet van het type xs:decimal zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:XmlnsUrl">
      <sch:assert id="XSD.anyURI.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:anyURI"><sch:name/> moet van het type xs:anyURI zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ZoneContainingStops">
      <sch:assert id="XSD.boolean.waarde" diagnostics="opl.waarde" test="normalize-space(.) castable as xs:boolean"><sch:name/> moet van het type xs:boolean zijn (gevonden: '<sch:value-of select="."/>')</sch:assert>
    </sch:rule>
  </sch:pattern>
</sch:schema>
