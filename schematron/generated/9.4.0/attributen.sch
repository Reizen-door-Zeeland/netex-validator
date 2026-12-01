<?xml version="1.0" encoding="UTF-8"?>
<!-- GEGENEREERD door schematron/tools/xsd2sch.py uit de NL XSD 9.4.0: niet met de hand wijzigen.
     attributen: attributen: toegestaan, verplicht, vaste waarde en waardetype.
     Bereik: 9.4.0 (alleen wat afwijkt van de gemeenschappelijke regels). Geen zelfstandig schema: gebruik schematron/nl-<versie>.sch. -->
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" queryBinding="xslt2">
  <sch:pattern id="XSD.attributen.9_4_0">
    <sch:rule context="/netex:PublicationDelivery">
      <sch:assert id="XSD.publicationDelivery.attr.version.vast" diagnostics="opl.attr.vast" test="empty(@version) or @version = 'ntx:1.1'">attribuut version van <sch:name/> moet de vaste waarde 'ntx:1.1' hebben</sch:assert>
    </sch:rule>
    <sch:rule context="netex:AvailabilityCondition/netex:timebands">
      <sch:assert id="XSD.timebands.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:Block/netex:EndPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('nameOfRefClass', 'version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('nameOfRefClass', 'version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Block/netex:StartPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('nameOfRefClass', 'version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('nameOfRefClass', 'version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:CompositeFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-composite.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-composite.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-composite.attr.version.vast" diagnostics="opl.attr.vast" test="empty(@version) or @version = '9.4.0'">attribuut version van <sch:name/> moet de vaste waarde '9.4.0' hebben</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleServiceProperties/netex:Extensions">
      <sch:assert id="XSD.extensionFlexibleServiceProperties.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:GeneralFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-general.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-general.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-general.attr.version.vast" diagnostics="opl.attr.vast" test="empty(@version) or @version = '9.4.0'">attribuut version van <sch:name/> moet de vaste waarde '9.4.0' hebben</sch:assert>
    </sch:rule>
    <sch:rule context="netex:HailAndRideArea/netex:EndPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:HailAndRideArea/netex:StartPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:InfrastructureFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-infra.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-infra.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-infra.attr.version.vast" diagnostics="opl.attr.vast" test="empty(@version) or @version = '9.4.0'">attribuut version van <sch:name/> moet de vaste waarde '9.4.0' hebben</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Line/netex:Extensions">
      <sch:assert id="XSD.extensionFlexibleLineParameters.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:ResourceFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-resource.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-resource.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-resource.attr.version.vast" diagnostics="opl.attr.vast" test="empty(@version) or @version = '9.4.0'">attribuut version van <sch:name/> moet de vaste waarde '9.4.0' hebben</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RouteLink/netex:FromPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RouteLink/netex:ToPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceCalendarFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-calendar.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-calendar.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-calendar.attr.version.vast" diagnostics="opl.attr.vast" test="empty(@version) or @version = '9.4.0'">attribuut version van <sch:name/> moet de vaste waarde '9.4.0' hebben</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-service.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-service.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-service.attr.version.vast" diagnostics="opl.attr.vast" test="empty(@version) or @version = '9.4.0'">attribuut version van <sch:name/> moet de vaste waarde '9.4.0' hebben</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourney/netex:runTimes">
      <sch:assert id="XSD.runTimes.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourneyInterchange/netex:FromPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourneyInterchange/netex:ToPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SiteFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-site.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-site.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-site.attr.version.vast" diagnostics="opl.attr.vast" test="empty(@version) or @version = '9.4.0'">attribuut version van <sch:name/> moet de vaste waarde '9.4.0' hebben</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimeDemandType/netex:runTimes">
      <sch:assert id="XSD.runTimes.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimetableFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-timetable.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-timetable.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-timetable.attr.version.vast" diagnostics="opl.attr.vast" test="empty(@version) or @version = '9.4.0'">attribuut version van <sch:name/> moet de vaste waarde '9.4.0' hebben</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimingLink/netex:FromPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-optional-class.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('nameOfRefClass', 'version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('nameOfRefClass', 'version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-optional-class.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimingLink/netex:ToPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-optional-class.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('nameOfRefClass', 'version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('nameOfRefClass', 'version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-optional-class.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:VehicleScheduleFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-vehicle.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-vehicle.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-vehicle.attr.version.vast" diagnostics="opl.attr.vast" test="empty(@version) or @version = '9.4.0'">attribuut version van <sch:name/> moet de vaste waarde '9.4.0' hebben</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ActivationPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:AuthorityRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:AvailabilityConditionRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BookingArrangement">
      <sch:assert id="XSD.BookingArrangement.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.BookingArrangement.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.BookingArrangement.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.BookingArrangement.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.BookingArrangement.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BookingArrangementRef">
      <sch:assert id="XSD.BookingArrangement.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.BookingArrangement.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.BookingArrangement.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.BookingArrangement.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.BookingArrangement.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BrandingRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DayOffset">
      <sch:assert id="XSD.integer.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DayTypeRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DeadRunJourneyPatternRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DeadRunRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultDataSourceRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultResponsibilitySetRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DestinationDisplayRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleArea">
      <sch:assert id="XSD.flexibleArea.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.flexibleArea.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.flexibleArea.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.flexibleArea.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.flexibleArea.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexiblePointProperties">
      <sch:assert id="XSD.flexiblePointProperties.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.flexiblePointProperties.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.flexiblePointProperties.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.flexiblePointProperties.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.flexiblePointProperties.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleServiceProperties">
      <sch:assert id="XSD.flexibleServiceProperties.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.flexibleServiceProperties.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.flexibleServiceProperties.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.flexibleServiceProperties.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.flexibleServiceProperties.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleServicePropertiesRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleStopPlaceRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FromJourneyRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:LineRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MaximumBookingPeriod">
      <sch:assert id="XSD.duration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MaximumTravelDistance">
      <sch:assert id="XSD.DistanceType.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:NoticeRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:NoticedObjectRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('nameOfRefClass', 'version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('nameOfRefClass', 'version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:OnwardRouteLinkRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:OnwardTimingLinkRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:OperationalContextRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:OperatorRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PassengerCapacityRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ProjectToPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('nameOfRefClass', 'version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('nameOfRefClass', 'version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:QuayRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ResponsibleAreaRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('nameOfRefClass', 'version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('nameOfRefClass', 'version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ResponsibleOrganisationRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('nameOfRefClass', 'version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('nameOfRefClass', 'version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RoutePointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RouteRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SafeDurationFactor">
      <sch:assert id="XSD.decimal.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SafeDurationOffset">
      <sch:assert id="XSD.positiveInteger.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ScheduledStopPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourneyPatternRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourneyRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StopAreaRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StopPlaceRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TariffZoneRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimeDemandTypeRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimebandRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimingLinkRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimingPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ToJourneyRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfActivationRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfProductCategoryRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfResponsibilityRoleRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfServiceRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:VehicleJourneyRunTime">
      <sch:assert id="XSD.journeyRunTime.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.journeyRunTime.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.journeyRunTime.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.journeyRunTime.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.journeyRunTime.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:VehicleTypeRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:bookingArrangements">
      <sch:assert id="XSD.bookingArrangements.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:flexibleServiceProperties">
      <sch:assert id="XSD.flexibleServiceProperties.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:frequencyGroups">
      <sch:assert id="XSD.frequencyGroups.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
  </sch:pattern>
</sch:schema>
