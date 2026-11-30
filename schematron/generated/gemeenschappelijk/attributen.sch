<?xml version="1.0" encoding="UTF-8"?>
<!-- GEGENEREERD door schematron/tools/xsd2sch.py uit de NL XSD's 9.3.0, 9.4.0, 9.4.1-draft: niet met de hand wijzigen.
     attributen: attributen: toegestaan, verplicht, vaste waarde en waardetype.
     Bereik: alle versies (9.3.0, 9.4.0, 9.4.1-draft). Geen zelfstandig schema: gebruik schematron/nl-<versie>.sch. -->
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" queryBinding="xslt2">
  <sch:pattern id="XSD.attributen.alle">
    <sch:rule context="/netex:PublicationDelivery/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="/netex:PublicationDelivery">
      <sch:assert id="XSD.publicationDelivery.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.publicationDelivery.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.publicationDelivery.attr.version.vast" diagnostics="opl.attr.vast" test="empty(@version) or @version = 'ntx:1.1'">attribuut version van <sch:name/> moet de vaste waarde 'ntx:1.1' hebben</sch:assert>
      <sch:assert id="XSD.publicationDelivery.attr.version.waarde" diagnostics="opl.attr.waarde" test="empty(@version) or (normalize-space(@version) castable as xs:NMTOKEN)">attribuut version van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@version"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Authority/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Block/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Block/netex:EndPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.nameOfRefClass" diagnostics="opl.attr.verplicht" test="exists(@nameOfRefClass)"><sch:name/> mist het verplichte attribuut nameOfRefClass</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.nameOfRefClass.waarde" diagnostics="opl.attr.waarde" test="empty(@nameOfRefClass) or (normalize-space(@nameOfRefClass) castable as xs:Name)">attribuut nameOfRefClass van <sch:name/> moet van het type xs:Name zijn (gevonden: '<sch:value-of select="@nameOfRefClass"/>')</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Block/netex:StartPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.nameOfRefClass" diagnostics="opl.attr.verplicht" test="exists(@nameOfRefClass)"><sch:name/> mist het verplichte attribuut nameOfRefClass</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.nameOfRefClass.waarde" diagnostics="opl.attr.waarde" test="empty(@nameOfRefClass) or (normalize-space(@nameOfRefClass) castable as xs:Name)">attribuut nameOfRefClass van <sch:name/> moet van het type xs:Name zijn (gevonden: '<sch:value-of select="@nameOfRefClass"/>')</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Block/netex:dayTypes">
      <sch:assert id="XSD.journeyDayTypes.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:Branding/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Codespace/netex:Description">
      <sch:assert id="XSD.string.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:CompositeFrame/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:CompositeFrame/netex:FrameDefaults">
      <sch:assert id="XSD.VersionFrameDefaultsStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:CompositeFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-composite.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-composite.attr.ref.waarde" diagnostics="opl.attr.waarde" test="empty(@ref) or (normalize-space(@ref) = ('NL:BISON:TypeOfFrame:NL_TT_BASELINE', 'NL:BISON:TypeOfFrame:NL_TT_DELTA', 'NL:BISON:TypeOfFrame:NL_CODESPACES', 'NL:BISON:TypeOfFrame:NL_BISON_ENUMS', 'NL:BISON:TypeOfFrame:NL_DOVA_LISTS', 'NL:BISON:TypeOfFrame:NL_VEHICLES'))">attribuut ref van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@ref"/>' (toegestaan: NL:BISON:TypeOfFrame:NL_TT_BASELINE, NL:BISON:TypeOfFrame:NL_TT_DELTA, NL:BISON:TypeOfFrame:NL_CODESPACES, NL:BISON:TypeOfFrame:NL_BISON_ENUMS, NL:BISON:TypeOfFrame:NL_DOVA_LISTS, NL:BISON:TypeOfFrame:NL_VEHICLES)</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-composite.attr.ref.waarde" diagnostics="opl.attr.waarde" test="empty(@ref) or (normalize-space(@ref) castable as xs:NMTOKEN)">attribuut ref van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@ref"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:CompositeFrame/netex:ValidBetween">
      <sch:assert id="XSD.ValidBetween.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:DataSource/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DeadRun/netex:Monitored">
      <sch:assert id="XSD.boolean.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DeadRun/netex:dayTypes">
      <sch:assert id="XSD.journeyDayTypes.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:DeadRunJourneyPattern/netex:pointsInSequence">
      <sch:assert id="XSD.pointsInSequence.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:DestinationDisplay/netex:vias">
      <sch:assert id="XSD.vias.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:DestinationDisplayVariant/netex:Extensions">
      <sch:assert id="XSD.extensionMaxLength.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:DestinationDisplayVariant/netex:vias">
      <sch:assert id="XSD.vias.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleArea/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleArea/netex:members">
      <sch:assert id="XSD.members.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleRoute/netex:pointsInSequence">
      <sch:assert id="XSD.pointsInSequence.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleStopPlace/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleStopPlace/netex:PublicCode">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:GeneralFrame/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:GeneralFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-general.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-general.attr.ref.waarde" diagnostics="opl.attr.waarde" test="empty(@ref) or (normalize-space(@ref) = ('NL:BISON:TypeOfFrame:NL_AuthorityList', 'NL:BISON:TypeOfFrame:NL_TariffZoneList', 'NL:BISON:TypeOfFrame:NL_NetworkList', 'NL:BISON:TypeOfFrame:NL_TypeOfEquipmentValues', 'NL:BISON:TypeOfFrame:NL_TypeOfActivationValues', 'NL:BISON:TypeOfFrame:NL_TypeOfServiceValues', 'NL:BISON:TypeOfFrame:NL_TechnicalEnumerations'))">attribuut ref van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@ref"/>' (toegestaan: NL:BISON:TypeOfFrame:NL_AuthorityList, NL:BISON:TypeOfFrame:NL_TariffZoneList, NL:BISON:TypeOfFrame:NL_NetworkList, NL:BISON:TypeOfFrame:NL_TypeOfEquipmentValues, NL:BISON:TypeOfFrame:NL_TypeOfActivationValues, NL:BISON:TypeOfFrame:NL_TypeOfServiceValues, NL:BISON:TypeOfFrame:NL_TechnicalEnumerations)</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-general.attr.ref.waarde" diagnostics="opl.attr.waarde" test="empty(@ref) or (normalize-space(@ref) castable as xs:NMTOKEN)">attribuut ref van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@ref"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:GeneralFrame/netex:members">
      <sch:assert id="XSD.members.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:GroupOfLines/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:GroupOfLines/netex:GroupOfLinesType">
      <sch:assert id="XSD.GroupOfLinesTypeEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:GroupOfLines/netex:members">
      <sch:assert id="XSD.members.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:HailAndRideArea/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:HailAndRideArea/netex:EndPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:HailAndRideArea/netex:StartPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:HeadwayJourneyGroup/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:InfrastructureFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-infra.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-infra.attr.ref.waarde" diagnostics="opl.attr.waarde" test="empty(@ref) or (normalize-space(@ref) = ('NL:BISON:TypeOfFrame:NL_TT_INFRA'))">attribuut ref van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@ref"/>' (toegestaan: NL:BISON:TypeOfFrame:NL_TT_INFRA)</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-infra.attr.ref.waarde" diagnostics="opl.attr.waarde" test="empty(@ref) or (normalize-space(@ref) castable as xs:NMTOKEN)">attribuut ref van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@ref"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Line/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Line/netex:Monitored">
      <sch:assert id="XSD.boolean.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Line/netex:PublicCode">
      <sch:assert id="XSD.normalizedString.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Network/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Network/netex:GroupOfLinesType">
      <sch:assert id="XSD.GroupOfLinesTypeEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Operator/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ResourceFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-resource.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-resource.attr.ref.waarde" diagnostics="opl.attr.waarde" test="empty(@ref) or (normalize-space(@ref) = ('NL:BISON:TypeOfFrame:NL_TT_RESOURCE', 'NL:BISON:TypeOfFrame:NL_VEH_RESOURCE'))">attribuut ref van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@ref"/>' (toegestaan: NL:BISON:TypeOfFrame:NL_TT_RESOURCE, NL:BISON:TypeOfFrame:NL_VEH_RESOURCE)</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-resource.attr.ref.waarde" diagnostics="opl.attr.waarde" test="empty(@ref) or (normalize-space(@ref) castable as xs:NMTOKEN)">attribuut ref van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@ref"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RhythmicalJourneyGroup/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RhythmicalJourneyGroup/netex:timebands">
      <sch:assert id="XSD.timebands.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:Route/netex:pointsInSequence">
      <sch:assert id="XSD.pointsInSequence.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:RouteLink/netex:FromPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RouteLink/netex:ToPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ScheduledStopPoint/netex:TopographicPlaceView">
      <sch:assert id="XSD.TopographicPlaceView.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:ScheduledStopPoint/netex:stopAreas">
      <sch:assert id="XSD.stopAreas.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceCalendarFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-calendar.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-calendar.attr.ref.waarde" diagnostics="opl.attr.waarde" test="empty(@ref) or (normalize-space(@ref) = ('NL:BISON:TypeOfFrame:NL_TT_CALENDAR'))">attribuut ref van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@ref"/>' (toegestaan: NL:BISON:TypeOfFrame:NL_TT_CALENDAR)</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-calendar.attr.ref.waarde" diagnostics="opl.attr.waarde" test="empty(@ref) or (normalize-space(@ref) castable as xs:NMTOKEN)">attribuut ref van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@ref"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceCalendarFrame/netex:dayTypes">
      <sch:assert id="XSD.dayTypes.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceCalendarFrame/netex:timebands">
      <sch:assert id="XSD.timebands.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceFrame/netex:FrameDefaults">
      <sch:assert id="XSD.VersionFrameDefaultsStructure-service.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-service.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-service.attr.ref.waarde" diagnostics="opl.attr.waarde" test="empty(@ref) or (normalize-space(@ref) = ('NL:BISON:TypeOfFrame:NL_TT_SERVICE'))">attribuut ref van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@ref"/>' (toegestaan: NL:BISON:TypeOfFrame:NL_TT_SERVICE)</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-service.attr.ref.waarde" diagnostics="opl.attr.waarde" test="empty(@ref) or (normalize-space(@ref) castable as xs:NMTOKEN)">attribuut ref van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@ref"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceFrame/netex:stopAreas">
      <sch:assert id="XSD.stopAreas.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourney/netex:Monitored">
      <sch:assert id="XSD.boolean.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourney/netex:dayTypes">
      <sch:assert id="XSD.journeyDayTypes.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourneyInterchange/netex:FromPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourneyInterchange/netex:ToPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourneyPattern/netex:pointsInSequence">
      <sch:assert id="XSD.pointsInSequence.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:SiteFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-site.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-site.attr.ref.waarde" diagnostics="opl.attr.waarde" test="empty(@ref) or (normalize-space(@ref) = ('NL:BISON:TypeOfFrame:NL_TT_SITE'))">attribuut ref van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@ref"/>' (toegestaan: NL:BISON:TypeOfFrame:NL_TT_SITE)</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-site.attr.ref.waarde" diagnostics="opl.attr.waarde" test="empty(@ref) or (normalize-space(@ref) castable as xs:NMTOKEN)">attribuut ref van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@ref"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StopArea/netex:PublicCode">
      <sch:assert id="XSD.normalizedString.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StopArea/netex:TopographicPlaceView">
      <sch:assert id="XSD.TopographicPlaceView.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:TariffZone/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimetableFrame/netex:Monitored">
      <sch:assert id="XSD.boolean.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimetableFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-timetable.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-timetable.attr.ref.waarde" diagnostics="opl.attr.waarde" test="empty(@ref) or (normalize-space(@ref) = ('NL:BISON:TypeOfFrame:NL_TT_TIMETABLE'))">attribuut ref van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@ref"/>' (toegestaan: NL:BISON:TypeOfFrame:NL_TT_TIMETABLE)</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-timetable.attr.ref.waarde" diagnostics="opl.attr.waarde" test="empty(@ref) or (normalize-space(@ref) castable as xs:NMTOKEN)">attribuut ref van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@ref"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimingLink/netex:FromPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-optional-class.attr.nameOfRefClass.waarde" diagnostics="opl.attr.waarde" test="empty(@nameOfRefClass) or (normalize-space(@nameOfRefClass) castable as xs:Name)">attribuut nameOfRefClass van <sch:name/> moet van het type xs:Name zijn (gevonden: '<sch:value-of select="@nameOfRefClass"/>')</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-optional-class.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimingLink/netex:ToPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-optional-class.attr.nameOfRefClass.waarde" diagnostics="opl.attr.waarde" test="empty(@nameOfRefClass) or (normalize-space(@nameOfRefClass) castable as xs:Name)">attribuut nameOfRefClass van <sch:name/> moet van het type xs:Name zijn (gevonden: '<sch:value-of select="@nameOfRefClass"/>')</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-optional-class.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TransportAdministrativeZone/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfActivation/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfEntity/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfEquipment/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfFrame/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfProductCategory/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfResponsibilityRole/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfService/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ValueSet/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Vehicle/netex:ValidBetween">
      <sch:assert id="XSD.ValidBetween.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:VehicleScheduleFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-vehicle.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-vehicle.attr.ref.waarde" diagnostics="opl.attr.waarde" test="empty(@ref) or (normalize-space(@ref) = ('NL:BISON:TypeOfFrame:NL_TT_VEHICLE'))">attribuut ref van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@ref"/>' (toegestaan: NL:BISON:TypeOfFrame:NL_TT_VEHICLE)</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-vehicle.attr.ref.waarde" diagnostics="opl.attr.waarde" test="empty(@ref) or (normalize-space(@ref) castable as xs:NMTOKEN)">attribuut ref van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@ref"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:VehicleType/netex:Description">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:VehicleType/netex:Extensions">
      <sch:assert id="XSD.extensionTypeOfProductCategory.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:Via/netex:Extensions">
      <sch:assert id="XSD.extensionViaOrder.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="gml:LineString">
      <sch:assert id="XSD.LineString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'srsName', 'srsDimension')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'srsName', 'srsDimension')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.LineString.attr.gml:id" diagnostics="opl.attr.verplicht" test="exists(@gml:id)"><sch:name/> mist het verplichte attribuut gml:id</sch:assert>
      <sch:assert id="XSD.LineString.attr.gml:id.waarde" diagnostics="opl.attr.waarde" test="empty(@gml:id) or (normalize-space(@gml:id) castable as xs:ID)">attribuut gml:id van <sch:name/> moet van het type xs:ID zijn (gevonden: '<sch:value-of select="@gml:id"/>')</sch:assert>
      <sch:assert id="XSD.LineString.attr.srsName.vast" diagnostics="opl.attr.vast" test="empty(@srsName) or @srsName = 'EPSG:28992'">attribuut srsName van <sch:name/> moet de vaste waarde 'EPSG:28992' hebben</sch:assert>
      <sch:assert id="XSD.LineString.attr.srsName.waarde" diagnostics="opl.attr.waarde" test="empty(@srsName) or (normalize-space(@srsName) castable as xs:anyURI)">attribuut srsName van <sch:name/> moet van het type xs:anyURI zijn (gevonden: '<sch:value-of select="@srsName"/>')</sch:assert>
      <sch:assert id="XSD.LineString.attr.srsDimension.vast" diagnostics="opl.attr.vast" test="empty(@srsDimension) or @srsDimension = '2'">attribuut srsDimension van <sch:name/> moet de vaste waarde '2' hebben</sch:assert>
      <sch:assert id="XSD.LineString.attr.srsDimension.waarde" diagnostics="opl.attr.waarde" test="empty(@srsDimension) or (normalize-space(@srsDimension) castable as xs:positiveInteger)">attribuut srsDimension van <sch:name/> moet van het type xs:positiveInteger zijn (gevonden: '<sch:value-of select="@srsDimension"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="gml:LinearRing">
      <sch:assert id="XSD.LinearRing.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="gml:Polygon">
      <sch:assert id="XSD.Polygon.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'srsName', 'srsDimension')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'srsName', 'srsDimension')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.Polygon.attr.gml:id" diagnostics="opl.attr.verplicht" test="exists(@gml:id)"><sch:name/> mist het verplichte attribuut gml:id</sch:assert>
      <sch:assert id="XSD.Polygon.attr.gml:id.waarde" diagnostics="opl.attr.waarde" test="empty(@gml:id) or (normalize-space(@gml:id) castable as xs:ID)">attribuut gml:id van <sch:name/> moet van het type xs:ID zijn (gevonden: '<sch:value-of select="@gml:id"/>')</sch:assert>
      <sch:assert id="XSD.Polygon.attr.srsName.vast" diagnostics="opl.attr.vast" test="empty(@srsName) or @srsName = 'EPSG:28992'">attribuut srsName van <sch:name/> moet de vaste waarde 'EPSG:28992' hebben</sch:assert>
      <sch:assert id="XSD.Polygon.attr.srsName.waarde" diagnostics="opl.attr.waarde" test="empty(@srsName) or (normalize-space(@srsName) castable as xs:anyURI)">attribuut srsName van <sch:name/> moet van het type xs:anyURI zijn (gevonden: '<sch:value-of select="@srsName"/>')</sch:assert>
      <sch:assert id="XSD.Polygon.attr.srsDimension.vast" diagnostics="opl.attr.vast" test="empty(@srsDimension) or @srsDimension = '2'">attribuut srsDimension van <sch:name/> moet de vaste waarde '2' hebben</sch:assert>
      <sch:assert id="XSD.Polygon.attr.srsDimension.waarde" diagnostics="opl.attr.waarde" test="empty(@srsDimension) or (normalize-space(@srsDimension) castable as xs:positiveInteger)">attribuut srsDimension van <sch:name/> moet van het type xs:positiveInteger zijn (gevonden: '<sch:value-of select="@srsDimension"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="gml:exterior">
      <sch:assert id="XSD.LinearRingType.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="gml:pos">
      <sch:assert id="XSD.pos.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('srsName', 'srsDimension')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('srsName', 'srsDimension')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.pos.attr.srsName.vast" diagnostics="opl.attr.vast" test="empty(@srsName) or @srsName = 'EPSG:28992'">attribuut srsName van <sch:name/> moet de vaste waarde 'EPSG:28992' hebben</sch:assert>
      <sch:assert id="XSD.pos.attr.srsName.waarde" diagnostics="opl.attr.waarde" test="empty(@srsName) or (normalize-space(@srsName) castable as xs:anyURI)">attribuut srsName van <sch:name/> moet van het type xs:anyURI zijn (gevonden: '<sch:value-of select="@srsName"/>')</sch:assert>
      <sch:assert id="XSD.pos.attr.srsDimension.vast" diagnostics="opl.attr.vast" test="empty(@srsDimension) or @srsDimension = '2'">attribuut srsDimension van <sch:name/> moet de vaste waarde '2' hebben</sch:assert>
      <sch:assert id="XSD.pos.attr.srsDimension.waarde" diagnostics="opl.attr.waarde" test="empty(@srsDimension) or (normalize-space(@srsDimension) castable as xs:positiveInteger)">attribuut srsDimension van <sch:name/> moet van het type xs:positiveInteger zijn (gevonden: '<sch:value-of select="@srsDimension"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="gml:posList">
      <sch:assert id="XSD.posList.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('count', 'srsName', 'srsDimension')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('count', 'srsName', 'srsDimension')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.posList.attr.count.waarde" diagnostics="opl.attr.waarde" test="empty(@count) or (normalize-space(@count) castable as xs:positiveInteger)">attribuut count van <sch:name/> moet van het type xs:positiveInteger zijn (gevonden: '<sch:value-of select="@count"/>')</sch:assert>
      <sch:assert id="XSD.posList.attr.srsName.vast" diagnostics="opl.attr.vast" test="empty(@srsName) or @srsName = 'EPSG:28992'">attribuut srsName van <sch:name/> moet de vaste waarde 'EPSG:28992' hebben</sch:assert>
      <sch:assert id="XSD.posList.attr.srsName.waarde" diagnostics="opl.attr.waarde" test="empty(@srsName) or (normalize-space(@srsName) castable as xs:anyURI)">attribuut srsName van <sch:name/> moet van het type xs:anyURI zijn (gevonden: '<sch:value-of select="@srsName"/>')</sch:assert>
      <sch:assert id="XSD.posList.attr.srsDimension.vast" diagnostics="opl.attr.vast" test="empty(@srsDimension) or @srsDimension = '2'">attribuut srsDimension van <sch:name/> moet de vaste waarde '2' hebben</sch:assert>
      <sch:assert id="XSD.posList.attr.srsDimension.waarde" diagnostics="opl.attr.waarde" test="empty(@srsDimension) or (normalize-space(@srsDimension) castable as xs:positiveInteger)">attribuut srsDimension van <sch:name/> moet van het type xs:positiveInteger zijn (gevonden: '<sch:value-of select="@srsDimension"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:AccessibilityAssessment">
      <sch:assert id="XSD.accessibilityAssessment.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.accessibilityAssessment.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.accessibilityAssessment.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.accessibilityAssessment.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.accessibilityAssessment.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:AccessibilityLimitation">
      <sch:assert id="XSD.accessibilityLimitationStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:ActivationPoint">
      <sch:assert id="XSD.activationPoint.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.activationPoint.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.activationPoint.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.activationPoint.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.activationPoint.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ActivationPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:AlightingUse">
      <sch:assert id="XSD.boolean.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Authority">
      <sch:assert id="XSD.authority.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version', 'status')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version', 'status')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.authority.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.authority.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.authority.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.authority.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.authority.attr.status.waarde" diagnostics="opl.attr.waarde" test="empty(@status) or (normalize-space(@status) = ('active', 'inactive', 'other'))">attribuut status van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@status"/>' (toegestaan: active, inactive, other)</sch:assert>
      <sch:assert id="XSD.authority.attr.status.waarde" diagnostics="opl.attr.waarde" test="empty(@status) or (normalize-space(@status) castable as xs:NMTOKEN)">attribuut status van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@status"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:AuthorityRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:AvailabilityCondition">
      <sch:assert id="XSD.availabilityCondition.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.availabilityCondition.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.availabilityCondition.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.availabilityCondition.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.availabilityCondition.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:AvailabilityConditionRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Block">
      <sch:assert id="XSD.block.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.block.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.block.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.block.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.block.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BoardingHeight">
      <sch:assert id="XSD.LengthType.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BoardingUse">
      <sch:assert id="XSD.boolean.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BookWhen">
      <sch:assert id="XSD.PurchaseWhenEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BookingAccess">
      <sch:assert id="XSD.BookingAccessEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BookingContact">
      <sch:assert id="XSD.contactStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:BookingMethods">
      <sch:assert id="XSD.BookingMethodListOfEnumerations.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BookingNote">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BookingUrl">
      <sch:assert id="XSD.websiteURI.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Branding">
      <sch:assert id="XSD.branding.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.branding.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.branding.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.branding.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.branding.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BrandingRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BusSubmode">
      <sch:assert id="XSD.BusSubmodeEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BuyWhen">
      <sch:assert id="XSD.PurchaseMomentListOfEnumerations.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:CoachSubmode">
      <sch:assert id="XSD.CoachSubmodeEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Codespace">
      <sch:assert id="XSD.codespace.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.codespace.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Colour">
      <sch:assert id="XSD.ColourValueType.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Comment">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:CompositeFrame">
      <sch:assert id="XSD.compositeFrame.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.compositeFrame.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.compositeFrame.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.compositeFrame.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.compositeFrame.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ContactPerson">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Crowding">
      <sch:assert id="XSD.CrowdingEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:CustomerServiceContactDetails">
      <sch:assert id="XSD.CustomerServiceContactDetails.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:DataSource">
      <sch:assert id="XSD.dataSource.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.dataSource.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.dataSource.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.dataSource.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.dataSource.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Date">
      <sch:assert id="XSD.date.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DayEvent">
      <sch:assert id="XSD.DayEventEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DayOfYear">
      <sch:assert id="XSD.gMonthDay.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DayType">
      <sch:assert id="XSD.dayType.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.dayType.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.dayType.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.dayType.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.dayType.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DayTypeAssignment">
      <sch:assert id="XSD.dayTypeAssignment.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version', 'order')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version', 'order')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.dayTypeAssignment.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.dayTypeAssignment.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.dayTypeAssignment.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.dayTypeAssignment.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.dayTypeAssignment.attr.order.vast" diagnostics="opl.attr.vast" test="empty(@order) or @order = '1'">attribuut order van <sch:name/> moet de vaste waarde '1' hebben</sch:assert>
      <sch:assert id="XSD.dayTypeAssignment.attr.order.waarde" diagnostics="opl.attr.waarde" test="empty(@order) or (normalize-space(@order) castable as xs:nonNegativeInteger)">attribuut order van <sch:name/> moet van het type xs:nonNegativeInteger zijn (gevonden: '<sch:value-of select="@order"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DayTypeRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DaysOfWeek">
      <sch:assert id="XSD.DaysOfWeekListOfEnumerations.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DeadRun">
      <sch:assert id="XSD.deadRun.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.deadRun.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.deadRun.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.deadRun.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.deadRun.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DeadRunJourneyPattern">
      <sch:assert id="XSD.deadRunJourneyPattern.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.deadRunJourneyPattern.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.deadRunJourneyPattern.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.deadRunJourneyPattern.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.deadRunJourneyPattern.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DeadRunJourneyPatternRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DeadRunRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DeadRunType">
      <sch:assert id="XSD.DeadRunTypeEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultCodespaceRef">
      <sch:assert id="XSD.SimpleObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.SimpleObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultCurrency">
      <sch:assert id="XSD.CurrencyType.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultDataSourceRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultLanguage">
      <sch:assert id="XSD.language.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultLocale">
      <sch:assert id="XSD.LocaleStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultLocationSystem">
      <sch:assert id="XSD.normalizedString.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultResponsibilitySetRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultSystemOfUnits">
      <sch:assert id="XSD.SystemOfUnits.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DepartureDayOffset">
      <sch:assert id="XSD.integer.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DepartureTime">
      <sch:assert id="XSD.time.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DestinationDisplay">
      <sch:assert id="XSD.destinationDisplay.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.destinationDisplay.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.destinationDisplay.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.destinationDisplay.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.destinationDisplay.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DestinationDisplayRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DestinationDisplayVariant">
      <sch:assert id="XSD.destinationDisplayVariant.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.destinationDisplayVariant.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.destinationDisplayVariant.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.destinationDisplayVariant.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.destinationDisplayVariant.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DestinationDisplayVariantMediaType">
      <sch:assert id="XSD.DeliveryVariantTypeEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DirectionType">
      <sch:assert id="XSD.DirectionTypeEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Distance">
      <sch:assert id="XSD.decimal.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DistanceFromStart">
      <sch:assert id="XSD.decimal.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Dynamic">
      <sch:assert id="XSD.DynamicAdvertisementEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Email">
      <sch:assert id="XSD.EmailAddressType.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:EndTime">
      <sch:assert id="XSD.time.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:EndTimeDayOffset">
      <sch:assert id="XSD.integer.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:EscalatorFreeAccess">
      <sch:assert id="XSD.LimitationStatusEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:EuroClass">
      <sch:assert id="XSD.normalizedString.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ExternalLineRef">
      <sch:assert id="XSD.ExternalObjectRefStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('type', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('type', 'ref')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.ExternalObjectRefStructure.attr.type" diagnostics="opl.attr.verplicht" test="exists(@type)"><sch:name/> mist het verplichte attribuut type</sch:assert>
      <sch:assert id="XSD.ExternalObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FareClass">
      <sch:assert id="XSD.FareClassEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FinishingDuration">
      <sch:assert id="XSD.duration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FirstAxleHeight">
      <sch:assert id="XSD.LengthType.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FirstDayOffset">
      <sch:assert id="XSD.integer.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FirstDepartureTime">
      <sch:assert id="XSD.time.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleLineType">
      <sch:assert id="XSD.FlexibleLineTypeEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleRoute">
      <sch:assert id="XSD.flexibleRoute.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.flexibleRoute.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.flexibleRoute.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.flexibleRoute.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.flexibleRoute.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleRouteType">
      <sch:assert id="XSD.FlexibleRouteTypeEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleServiceType">
      <sch:assert id="XSD.FlexibleServiceTypeEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleStopAssignment">
      <sch:assert id="XSD.flexibleStopAssignment.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version', 'order')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version', 'order')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.flexibleStopAssignment.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.flexibleStopAssignment.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.flexibleStopAssignment.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.flexibleStopAssignment.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.flexibleStopAssignment.attr.order.vast" diagnostics="opl.attr.vast" test="empty(@order) or @order = '1'">attribuut order van <sch:name/> moet de vaste waarde '1' hebben</sch:assert>
      <sch:assert id="XSD.flexibleStopAssignment.attr.order.waarde" diagnostics="opl.attr.waarde" test="empty(@order) or (normalize-space(@order) castable as xs:nonNegativeInteger)">attribuut order van <sch:name/> moet van het type xs:nonNegativeInteger zijn (gevonden: '<sch:value-of select="@order"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleStopPlace">
      <sch:assert id="XSD.flexibleStopPlace.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.flexibleStopPlace.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.flexibleStopPlace.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.flexibleStopPlace.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.flexibleStopPlace.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleStopPlaceRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ForAlighting">
      <sch:assert id="XSD.boolean.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ForBoarding">
      <sch:assert id="XSD.boolean.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FromDate">
      <sch:assert id="XSD.dateTime.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FromJourneyRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FrontText">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FuelType">
      <sch:assert id="XSD.FuelTypeEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FurtherDetails">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:GapToPlatform">
      <sch:assert id="XSD.LengthType.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:GeneralFrame">
      <sch:assert id="XSD.generalFrame.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.generalFrame.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.generalFrame.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.generalFrame.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.generalFrame.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:GroupOfLines">
      <sch:assert id="XSD.groupOfLines.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.groupOfLines.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.groupOfLines.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.groupOfLines.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.groupOfLines.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Guaranteed">
      <sch:assert id="XSD.boolean.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:HailAndRideArea">
      <sch:assert id="XSD.hailAndRideArea.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:HasHoist">
      <sch:assert id="XSD.boolean.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:HasLiftOrRamp">
      <sch:assert id="XSD.boolean.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:HeadwayJourneyGroup">
      <sch:assert id="XSD.headwayJourneyGroup.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.headwayJourneyGroup.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.headwayJourneyGroup.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.headwayJourneyGroup.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.headwayJourneyGroup.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Height">
      <sch:assert id="XSD.LengthType.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:HolidayTypes">
      <sch:assert id="XSD.HolidayTypesListOfEnumerations.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Image">
      <sch:assert id="XSD.imageURI.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:InfoLink">
      <sch:assert id="XSD.iconURI.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('typeOfInfoLink')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('typeOfInfoLink')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.iconURI.attr.typeOfInfoLink.vast" diagnostics="opl.attr.vast" test="empty(@typeOfInfoLink) or @typeOfInfoLink = 'icon'">attribuut typeOfInfoLink van <sch:name/> moet de vaste waarde 'icon' hebben</sch:assert>
    </sch:rule>
    <sch:rule context="netex:InfrastructureFrame">
      <sch:assert id="XSD.infrastructureFrame.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.infrastructureFrame.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.infrastructureFrame.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.infrastructureFrame.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.infrastructureFrame.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:IsAvailable">
      <sch:assert id="XSD.boolean.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:IsWaitPoint">
      <sch:assert id="XSD.boolean.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:JourneyLayover">
      <sch:assert id="XSD.journeyLayover.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.journeyLayover.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.journeyLayover.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.journeyLayover.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.journeyLayover.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:JourneyRunTime">
      <sch:assert id="XSD.journeyRunTime.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.journeyRunTime.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.journeyRunTime.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.journeyRunTime.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.journeyRunTime.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:JourneyWaitTime">
      <sch:assert id="XSD.journeyWaitTime.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.journeyWaitTime.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.journeyWaitTime.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.journeyWaitTime.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.journeyWaitTime.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Key">
      <sch:assert id="XSD.normalizedString.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:KeyValue">
      <sch:assert id="XSD.KeyValue.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:Language">
      <sch:assert id="XSD.language.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:LanguageUsage">
      <sch:assert id="XSD.languageUsage.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:LanguageUse">
      <sch:assert id="XSD.NMTOKEN.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:LastDayOffset">
      <sch:assert id="XSD.integer.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:LastDepartureTime">
      <sch:assert id="XSD.time.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:LatestBookingTime">
      <sch:assert id="XSD.time.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Layover">
      <sch:assert id="XSD.duration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Length">
      <sch:assert id="XSD.LengthType.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:LiftFreeAccess">
      <sch:assert id="XSD.LimitationStatusEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Line">
      <sch:assert id="XSD.line.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version', 'responsibilitySetRef')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version', 'responsibilitySetRef')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.line.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.line.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.line.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.line.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:LineRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Location">
      <sch:assert id="XSD.LocationStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:LowFloor">
      <sch:assert id="XSD.boolean.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MaxLength">
      <sch:assert id="XSD.NMTOKEN.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MaximumHeadwayInterval">
      <sch:assert id="XSD.duration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MaximumRange">
      <sch:assert id="XSD.DistanceType.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MaximumVelocity">
      <sch:assert id="XSD.SpeedType.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MayBeSkipped">
      <sch:assert id="XSD.boolean.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MetroSubmode">
      <sch:assert id="XSD.MetroSubmodeEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MinimumBookingPeriod">
      <sch:assert id="XSD.duration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MinimumHeadwayInterval">
      <sch:assert id="XSD.duration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MobilityFacilityList">
      <sch:assert id="XSD.MobilityFacilityList.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MobilityImpairedAccess">
      <sch:assert id="XSD.LimitationStatusEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Name">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Network">
      <sch:assert id="XSD.network.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version', 'status')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version', 'status')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.network.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.network.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.network.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.network.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.network.attr.status.waarde" diagnostics="opl.attr.waarde" test="empty(@status) or (normalize-space(@status) = ('active', 'inactive', 'other'))">attribuut status van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@status"/>' (toegestaan: active, inactive, other)</sch:assert>
      <sch:assert id="XSD.network.attr.status.waarde" diagnostics="opl.attr.waarde" test="empty(@status) or (normalize-space(@status) castable as xs:NMTOKEN)">attribuut status van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@status"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Notice">
      <sch:assert id="XSD.notice.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.notice.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.notice.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.notice.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.notice.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:NoticeAssignment">
      <sch:assert id="XSD.noticeAssignment.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version', 'order')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version', 'order')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.noticeAssignment.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.noticeAssignment.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.noticeAssignment.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.noticeAssignment.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.noticeAssignment.attr.order.waarde" diagnostics="opl.attr.waarde" test="empty(@order) or (normalize-space(@order) castable as xs:nonNegativeInteger)">attribuut order van <sch:name/> moet van het type xs:nonNegativeInteger zijn (gevonden: '<sch:value-of select="@order"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:NoticeRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:NoticedObjectRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.nameOfRefClass" diagnostics="opl.attr.verplicht" test="exists(@nameOfRefClass)"><sch:name/> mist het verplichte attribuut nameOfRefClass</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.nameOfRefClass.waarde" diagnostics="opl.attr.waarde" test="empty(@nameOfRefClass) or (normalize-space(@nameOfRefClass) castable as xs:Name)">attribuut nameOfRefClass van <sch:name/> moet van het type xs:Name zijn (gevonden: '<sch:value-of select="@nameOfRefClass"/>')</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:OnwardRouteLinkRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:OnwardTimingLinkRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:OperationalContext">
      <sch:assert id="XSD.operationalContext.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.operationalContext.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.operationalContext.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.operationalContext.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.operationalContext.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:OperationalContextRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:OperationalNumber">
      <sch:assert id="XSD.string.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Operator">
      <sch:assert id="XSD.operator.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.operator.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.operator.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.operator.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.operator.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:OperatorRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ParticipantRef">
      <sch:assert id="XSD.NMTOKEN.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PassengerCapacity">
      <sch:assert id="XSD.PassengerCapacity.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.PassengerCapacity.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.PassengerCapacity.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.PassengerCapacity.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.PassengerCapacity.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PassengerCapacityRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PassengerCommsFacilityList">
      <sch:assert id="XSD.PassengerCommsFacilityList.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PassengerStopAssignment">
      <sch:assert id="XSD.passengerStopAssignment.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version', 'order')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version', 'order')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.passengerStopAssignment.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.passengerStopAssignment.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.passengerStopAssignment.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.passengerStopAssignment.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.passengerStopAssignment.attr.order.vast" diagnostics="opl.attr.vast" test="empty(@order) or @order = '1'">attribuut order van <sch:name/> moet de vaste waarde '1' hebben</sch:assert>
      <sch:assert id="XSD.passengerStopAssignment.attr.order.waarde" diagnostics="opl.attr.waarde" test="empty(@order) or (normalize-space(@order) castable as xs:nonNegativeInteger)">attribuut order van <sch:name/> moet van het type xs:nonNegativeInteger zijn (gevonden: '<sch:value-of select="@order"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Phone">
      <sch:assert id="XSD.PhoneType.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PointOnLink">
      <sch:assert id="XSD.pointOnLink.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.pointOnLink.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.pointOnLink.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.pointOnLink.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.pointOnLink.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PointOnRoute">
      <sch:assert id="XSD.pointOnRoute.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version', 'order')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version', 'order')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.pointOnRoute.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.pointOnRoute.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.pointOnRoute.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.pointOnRoute.attr.order.waarde" diagnostics="opl.attr.waarde" test="empty(@order) or (normalize-space(@order) castable as xs:nonNegativeInteger)">attribuut order van <sch:name/> moet van het type xs:nonNegativeInteger zijn (gevonden: '<sch:value-of select="@order"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PointProjection">
      <sch:assert id="XSD.pointProjection.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.pointProjection.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.pointProjection.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.pointProjection.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.pointProjection.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PointStandingForAZone">
      <sch:assert id="XSD.boolean.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PreparationDuration">
      <sch:assert id="XSD.duration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Presentation">
      <sch:assert id="XSD.PresentationStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:Print">
      <sch:assert id="XSD.boolean.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PrivateCode">
      <sch:assert id="XSD.PrivateCodeStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('type')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('type')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.PrivateCodeStructure.attr.type" diagnostics="opl.attr.verplicht" test="exists(@type)"><sch:name/> mist het verplichte attribuut type</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ProjectToPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.nameOfRefClass" diagnostics="opl.attr.verplicht" test="exists(@nameOfRefClass)"><sch:name/> mist het verplichte attribuut nameOfRefClass</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.nameOfRefClass.waarde" diagnostics="opl.attr.waarde" test="empty(@nameOfRefClass) or (normalize-space(@nameOfRefClass) castable as xs:Name)">attribuut nameOfRefClass van <sch:name/> moet van het type xs:Name zijn (gevonden: '<sch:value-of select="@nameOfRefClass"/>')</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PropertyOfDay">
      <sch:assert id="XSD.propertyOfDay.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:PropulsionType">
      <sch:assert id="XSD.PropulsionTypeEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PublicationTimestamp">
      <sch:assert id="XSD.dateTime.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PushchairCapacity">
      <sch:assert id="XSD.nonNegativeInteger.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:QuayRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RailSubmode">
      <sch:assert id="XSD.RailSubmodeEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RegistrationNumber">
      <sch:assert id="XSD.string.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ResourceFrame">
      <sch:assert id="XSD.resourceFrame.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.resourceFrame.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.resourceFrame.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.resourceFrame.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.resourceFrame.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ResponsibilityRoleAssignment">
      <sch:assert id="XSD.responsibilityRoleAssignment.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.responsibilityRoleAssignment.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.responsibilityRoleAssignment.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.responsibilityRoleAssignment.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.responsibilityRoleAssignment.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ResponsibilitySet">
      <sch:assert id="XSD.responsibilitySet.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.responsibilitySet.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.responsibilitySet.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.responsibilitySet.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.responsibilitySet.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ResponsibleAreaRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.nameOfRefClass" diagnostics="opl.attr.verplicht" test="exists(@nameOfRefClass)"><sch:name/> mist het verplichte attribuut nameOfRefClass</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.nameOfRefClass.waarde" diagnostics="opl.attr.waarde" test="empty(@nameOfRefClass) or (normalize-space(@nameOfRefClass) castable as xs:Name)">attribuut nameOfRefClass van <sch:name/> moet van het type xs:Name zijn (gevonden: '<sch:value-of select="@nameOfRefClass"/>')</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ResponsibleOrganisationRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.nameOfRefClass" diagnostics="opl.attr.verplicht" test="exists(@nameOfRefClass)"><sch:name/> mist het verplichte attribuut nameOfRefClass</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.nameOfRefClass.waarde" diagnostics="opl.attr.waarde" test="empty(@nameOfRefClass) or (normalize-space(@nameOfRefClass) castable as xs:Name)">attribuut nameOfRefClass van <sch:name/> moet van het type xs:Name zijn (gevonden: '<sch:value-of select="@nameOfRefClass"/>')</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ReversingDirection">
      <sch:assert id="XSD.boolean.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RhythmicalJourneyGroup">
      <sch:assert id="XSD.rhythmicalJourneyGroup.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.rhythmicalJourneyGroup.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.rhythmicalJourneyGroup.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.rhythmicalJourneyGroup.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.rhythmicalJourneyGroup.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Route">
      <sch:assert id="XSD.route.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.route.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.route.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.route.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.route.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RouteLink">
      <sch:assert id="XSD.routeLink.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version', 'responsibilitySetRef')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version', 'responsibilitySetRef')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.routeLink.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.routeLink.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.routeLink.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.routeLink.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RoutePoint">
      <sch:assert id="XSD.routePoint.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.routePoint.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.routePoint.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.routePoint.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.routePoint.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RoutePointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RouteRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RunTime">
      <sch:assert id="XSD.duration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SanitaryFacilityList">
      <sch:assert id="XSD.SanitaryFacilityList.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ScheduledHeadwayInterval">
      <sch:assert id="XSD.duration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ScheduledStopPoint">
      <sch:assert id="XSD.scheduledStopPoint.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.scheduledStopPoint.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.scheduledStopPoint.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.scheduledStopPoint.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.scheduledStopPoint.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ScheduledStopPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Seasons">
      <sch:assert id="XSD.SeasonsListOfEnumerations.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SeatingCapacity">
      <sch:assert id="XSD.nonNegativeInteger.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SelfPropelled">
      <sch:assert id="XSD.boolean.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceCalendarFrame">
      <sch:assert id="XSD.serviceCalendarFrame.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.serviceCalendarFrame.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.serviceCalendarFrame.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.serviceCalendarFrame.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.serviceCalendarFrame.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceFacilitySet">
      <sch:assert id="XSD.serviceFacilitySet.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.serviceFacilitySet.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.serviceFacilitySet.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.serviceFacilitySet.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.serviceFacilitySet.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceFrame">
      <sch:assert id="XSD.serviceFrame.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.serviceFrame.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.serviceFrame.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.serviceFrame.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.serviceFrame.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourney">
      <sch:assert id="XSD.serviceJourney.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version', 'derivedFromVersionRef', 'derivedFromObjectRef')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version', 'derivedFromVersionRef', 'derivedFromObjectRef')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.serviceJourney.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.serviceJourney.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.serviceJourney.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.serviceJourney.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourneyInterchange">
      <sch:assert id="XSD.serviceJourneyInterchange.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.serviceJourneyInterchange.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.serviceJourneyInterchange.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.serviceJourneyInterchange.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.serviceJourneyInterchange.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourneyPattern">
      <sch:assert id="XSD.serviceJourneyPattern.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.serviceJourneyPattern.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.serviceJourneyPattern.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.serviceJourneyPattern.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.serviceJourneyPattern.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourneyPatternRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourneyRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ShortName">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SideText">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SiteFrame">
      <sch:assert id="XSD.siteFrame.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.siteFrame.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.siteFrame.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.siteFrame.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.siteFrame.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SpecialPlaceCapacity">
      <sch:assert id="XSD.nonNegativeInteger.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StakeholderRoleType">
      <sch:assert id="XSD.StakeholderRoleTypeListOfEnumerations.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StandingCapacity">
      <sch:assert id="XSD.nonNegativeInteger.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StartTime">
      <sch:assert id="XSD.time.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StartTimeDayOffset">
      <sch:assert id="XSD.integer.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StaySeated">
      <sch:assert id="XSD.boolean.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StepFreeAccess">
      <sch:assert id="XSD.LimitationStatusEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StopArea">
      <sch:assert id="XSD.stopArea.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.stopArea.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.stopArea.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.stopArea.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.stopArea.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StopAreaRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StopPlaceRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StopPointInJourneyPattern">
      <sch:assert id="XSD.stopPointInJourneyPattern.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version', 'order')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version', 'order')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.stopPointInJourneyPattern.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.stopPointInJourneyPattern.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.stopPointInJourneyPattern.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.stopPointInJourneyPattern.attr.order.waarde" diagnostics="opl.attr.waarde" test="empty(@order) or (normalize-space(@order) castable as xs:nonNegativeInteger)">attribuut order van <sch:name/> moet van het type xs:nonNegativeInteger zijn (gevonden: '<sch:value-of select="@order"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SummerTimeZoneOffset">
      <sch:assert id="XSD.decimal.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TariffZone">
      <sch:assert id="XSD.tariffZone.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version', 'status')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version', 'status')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.tariffZone.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.tariffZone.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.tariffZone.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.tariffZone.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.tariffZone.attr.status.waarde" diagnostics="opl.attr.waarde" test="empty(@status) or (normalize-space(@status) = ('active', 'inactive', 'other'))">attribuut status van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@status"/>' (toegestaan: active, inactive, other)</sch:assert>
      <sch:assert id="XSD.tariffZone.attr.status.waarde" diagnostics="opl.attr.waarde" test="empty(@status) or (normalize-space(@status) castable as xs:NMTOKEN)">attribuut status van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@status"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TariffZoneRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Text">
      <sch:assert id="XSD.MultilingualString.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('lang')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.MultilingualString.attr.lang.waarde" diagnostics="opl.attr.waarde" test="empty(@lang) or (normalize-space(@lang) castable as xs:language)">attribuut lang van <sch:name/> moet van het type xs:language zijn (gevonden: '<sch:value-of select="@lang"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TextColour">
      <sch:assert id="XSD.ColourValueType.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TicketingServiceFacilityList">
      <sch:assert id="XSD.TicketingServiceFacilityList.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Tides">
      <sch:assert id="XSD.TidesListOfEnumerations.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimeDemandType">
      <sch:assert id="XSD.timeDemandType.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.timeDemandType.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.timeDemandType.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.timeDemandType.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.timeDemandType.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimeDemandTypeRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimeZone">
      <sch:assert id="XSD.normalizedString.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimeZoneOffset">
      <sch:assert id="XSD.decimal.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Timeband">
      <sch:assert id="XSD.timeband.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.timeband.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.timeband.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.timeband.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.timeband.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimebandRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimetableFrame">
      <sch:assert id="XSD.timetableFrame.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.timetableFrame.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.timetableFrame.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.timetableFrame.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.timetableFrame.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimingLink">
      <sch:assert id="XSD.timingLink.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.timingLink.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.timingLink.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.timingLink.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.timingLink.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimingLinkRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimingPoint">
      <sch:assert id="XSD.timingPoint.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.timingPoint.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.timingPoint.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.timingPoint.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.timingPoint.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimingPointInJourneyPattern">
      <sch:assert id="XSD.timingPointInJourneyPattern.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version', 'order')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version', 'order')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.timingPointInJourneyPattern.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.timingPointInJourneyPattern.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.timingPointInJourneyPattern.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.timingPointInJourneyPattern.attr.order.waarde" diagnostics="opl.attr.waarde" test="empty(@order) or (normalize-space(@order) castable as xs:nonNegativeInteger)">attribuut order van <sch:name/> moet van het type xs:nonNegativeInteger zijn (gevonden: '<sch:value-of select="@order"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimingPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ToDate">
      <sch:assert id="XSD.dateTime.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ToJourneyRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TotalCapacity">
      <sch:assert id="XSD.nonNegativeInteger.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TramSubmode">
      <sch:assert id="XSD.TramSubmodeEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TransportAdministrativeZone">
      <sch:assert id="XSD.transportAdministrativeZone.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version', 'status')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version', 'status')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.transportAdministrativeZone.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.transportAdministrativeZone.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.transportAdministrativeZone.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.transportAdministrativeZone.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.transportAdministrativeZone.attr.status.waarde" diagnostics="opl.attr.waarde" test="empty(@status) or (normalize-space(@status) = ('active', 'inactive', 'other'))">attribuut status van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@status"/>' (toegestaan: active, inactive, other)</sch:assert>
      <sch:assert id="XSD.transportAdministrativeZone.attr.status.waarde" diagnostics="opl.attr.waarde" test="empty(@status) or (normalize-space(@status) castable as xs:NMTOKEN)">attribuut status van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@status"/>')</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TransportMode">
      <sch:assert id="XSD.TransportmodeEnum.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TransportSubmode">
      <sch:assert id="XSD.PtSubmodeChoice.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfActivation">
      <sch:assert id="XSD.typeOfActivation.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.typeOfActivation.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.typeOfActivation.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.typeOfActivation.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.typeOfActivation.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.typeOfActivation.attr.version.vast" diagnostics="opl.attr.vast" test="empty(@version) or @version = 'any'">attribuut version van <sch:name/> moet de vaste waarde 'any' hebben</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfActivationRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfEntity">
      <sch:assert id="XSD.displayTextLength.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.displayTextLength.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.displayTextLength.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.displayTextLength.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.displayTextLength.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.displayTextLength.attr.version.vast" diagnostics="opl.attr.vast" test="empty(@version) or @version = 'any'">attribuut version van <sch:name/> moet de vaste waarde 'any' hebben</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfEquipment">
      <sch:assert id="XSD.typeOfEquipment.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.typeOfEquipment.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.typeOfEquipment.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.typeOfEquipment.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.typeOfEquipment.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.typeOfEquipment.attr.version.vast" diagnostics="opl.attr.vast" test="empty(@version) or @version = 'any'">attribuut version van <sch:name/> moet de vaste waarde 'any' hebben</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfFrame">
      <sch:assert id="XSD.typeOfFrame.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.typeOfFrame.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.typeOfFrame.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.typeOfFrame.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.typeOfFrame.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfProductCategory">
      <sch:assert id="XSD.typeOfProductCategory.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.typeOfProductCategory.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.typeOfProductCategory.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.typeOfProductCategory.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.typeOfProductCategory.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfProductCategoryRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfResponsibilityRole">
      <sch:assert id="XSD.typeOfResponsibilityRole.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.typeOfResponsibilityRole.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.typeOfResponsibilityRole.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.typeOfResponsibilityRole.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.typeOfResponsibilityRole.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.typeOfResponsibilityRole.attr.version.vast" diagnostics="opl.attr.vast" test="empty(@version) or @version = 'any'">attribuut version van <sch:name/> moet de vaste waarde 'any' hebben</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfResponsibilityRoleRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfService">
      <sch:assert id="XSD.typeOfService.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.typeOfService.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.typeOfService.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.typeOfService.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.typeOfService.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
      <sch:assert id="XSD.typeOfService.attr.version.vast" diagnostics="opl.attr.vast" test="empty(@version) or @version = 'any'">attribuut version van <sch:name/> moet de vaste waarde 'any' hebben</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfServiceRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Url">
      <sch:assert id="XSD.websiteURI.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ValidDayBits">
      <sch:assert id="XSD.ValidDayBits.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Value">
      <sch:assert id="XSD.normalizedString.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ValueSet">
      <sch:assert id="XSD.valueSet.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.valueSet.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.valueSet.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.valueSet.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.valueSet.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Vehicle">
      <sch:assert id="XSD.vehicle.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version', 'responsibilitySetRef')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version', 'responsibilitySetRef')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.vehicle.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.vehicle.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.vehicle.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.vehicle.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:VehicleAccessFacilityList">
      <sch:assert id="XSD.VehicleAccessFacilityList.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:VehicleMode">
      <sch:assert id="XSD.TransportmodeEnum.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:VehicleScheduleFrame">
      <sch:assert id="XSD.vehicleScheduleFrame.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.vehicleScheduleFrame.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.vehicleScheduleFrame.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.vehicleScheduleFrame.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.vehicleScheduleFrame.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:VehicleType">
      <sch:assert id="XSD.vehicleType.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('id', 'modification', 'version')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
      <sch:assert id="XSD.vehicleType.attr.id" diagnostics="opl.attr.verplicht" test="exists(@id)"><sch:name/> mist het verplichte attribuut id</sch:assert>
      <sch:assert id="XSD.vehicleType.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) = ('new', 'delete', 'revise', 'unchanged', 'delta'))">attribuut modification van <sch:name/> heeft een waarde die niet is toegestaan: '<sch:value-of select="@modification"/>' (toegestaan: new, delete, revise, unchanged, delta)</sch:assert>
      <sch:assert id="XSD.vehicleType.attr.modification.waarde" diagnostics="opl.attr.waarde" test="empty(@modification) or (normalize-space(@modification) castable as xs:NMTOKEN)">attribuut modification van <sch:name/> moet van het type xs:NMTOKEN zijn (gevonden: '<sch:value-of select="@modification"/>')</sch:assert>
      <sch:assert id="XSD.vehicleType.attr.version" diagnostics="opl.attr.verplicht" test="exists(@version)"><sch:name/> mist het verplichte attribuut version</sch:assert>
    </sch:rule>
    <sch:rule context="netex:VehicleTypeRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.attr.ref" diagnostics="opl.attr.verplicht" test="exists(@ref)"><sch:name/> mist het verplichte attribuut ref</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Via">
      <sch:assert id="XSD.via.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:ViaOrder">
      <sch:assert id="XSD.nonNegativeInteger.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:WaitTime">
      <sch:assert id="XSD.duration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:WaterSubmode">
      <sch:assert id="XSD.WaterSubmodeEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:WeeksOfMonth">
      <sch:assert id="XSD.WeeksOfMonthListOfEnumerations.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Weight">
      <sch:assert id="XSD.WeightType.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:WheelchairAccess">
      <sch:assert id="XSD.LimitationStatusEnumeration.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:WheelchairPlaceCapacity">
      <sch:assert id="XSD.nonNegativeInteger.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Width">
      <sch:assert id="XSD.LengthType.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Xmlns">
      <sch:assert id="XSD.ObjectIdType.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:XmlnsUrl">
      <sch:assert id="XSD.anyURI.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ZoneContainingStops">
      <sch:assert id="XSD.boolean.attr" diagnostics="opl.attr" test="empty(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> mag geen attributen hebben (gevonden: <sch:value-of select="name(@*[not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:activationPoints">
      <sch:assert id="XSD.activationPoints.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:areas">
      <sch:assert id="XSD.areas.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:blocks">
      <sch:assert id="XSD.blocks.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:capacities">
      <sch:assert id="XSD.passengerCapacities_RelStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:codespaces">
      <sch:assert id="XSD.codespaces.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:contentValidityConditions">
      <sch:assert id="XSD.contentValidityConditions.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:dataObjects">
      <sch:assert id="XSD.dataObjects.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:dataSources">
      <sch:assert id="XSD.dataSources.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:dayTypeAssignments">
      <sch:assert id="XSD.dayTypeAssignments.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:destinationDisplays">
      <sch:assert id="XSD.destinationDisplays.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:facilities">
      <sch:assert id="XSD.facilities.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:flexibleStopPlaces">
      <sch:assert id="XSD.flexibleStopPlaces.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:frames">
      <sch:assert id="XSD.frames.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:groupsOfLines">
      <sch:assert id="XSD.groupsOfLines.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:infoLinks">
      <sch:assert id="XSD.infoLinks.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:journeyInterchanges">
      <sch:assert id="XSD.journeyInterchanges.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:journeyPatterns">
      <sch:assert id="XSD.journeyPatterns.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:journeys">
      <sch:assert id="XSD.journeys.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:keyList">
      <sch:assert id="XSD.KeyListStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:languages">
      <sch:assert id="XSD.languages.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:layovers">
      <sch:assert id="XSD.layovers.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:limitations">
      <sch:assert id="XSD.limitationsStructure.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:lines">
      <sch:assert id="XSD.lines.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:noticeAssignments">
      <sch:assert id="XSD.noticeAssignments.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:notices">
      <sch:assert id="XSD.notices.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:operationalContexts">
      <sch:assert id="XSD.operationalContexts.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:organisations">
      <sch:assert id="XSD.organisations.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:passingThrough">
      <sch:assert id="XSD.passingThrough.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:privateCodes">
      <sch:assert id="XSD.privateCodes.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:projections">
      <sch:assert id="XSD.projections.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:properties">
      <sch:assert id="XSD.properties.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:responsibilitySets">
      <sch:assert id="XSD.responsibilitySets.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:roles">
      <sch:assert id="XSD.roles.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:routeLinks">
      <sch:assert id="XSD.routeLinks.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:routePoints">
      <sch:assert id="XSD.routePoints.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:routes">
      <sch:assert id="XSD.routes.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:scheduledStopPoints">
      <sch:assert id="XSD.scheduledStopPoints.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:stopAssignments">
      <sch:assert id="XSD.stopAssignments.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:tariffZones">
      <sch:assert id="XSD.tariffZones.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:timeDemandTypes">
      <sch:assert id="XSD.timeDemandTypes.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:timingLinks">
      <sch:assert id="XSD.timingLinks.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:timingPoints">
      <sch:assert id="XSD.timingPoints.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:typesOfValue">
      <sch:assert id="XSD.typesOfValue.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:validityConditions">
      <sch:assert id="XSD.journeyValidityConditions.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:values">
      <sch:assert id="XSD.values.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:variants">
      <sch:assert id="XSD.variants.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:vehicleJourneys">
      <sch:assert id="XSD.vehicleJourneys.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:vehicleTypes">
      <sch:assert id="XSD.vehicleTypes.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:vehicles">
      <sch:assert id="XSD.vehicles.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:waitTimes">
      <sch:assert id="XSD.waitTimes.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
    <sch:rule context="netex:zones">
      <sch:assert id="XSD.zones.attr" diagnostics="opl.attr" test="empty(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))])"><sch:name/> heeft een attribuut dat hier niet is toegestaan: <sch:value-of select="name(@*[not(local-name() = ('')) and not(namespace-uri() = ('http://www.w3.org/2001/XMLSchema-instance', 'http://www.w3.org/XML/1998/namespace'))][1])"/></sch:assert>
    </sch:rule>
  </sch:pattern>
</sch:schema>
