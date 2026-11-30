<?xml version="1.0" encoding="UTF-8"?>
<!-- GEGENEREERD door schematron/tools/xsd2sch.py uit de NL XSD's 9.3.0, 9.4.0, 9.4.1-draft: niet met de hand wijzigen.
     structuur: welke elementen waar mogen staan: toegestaan, verplicht, aantal, volgorde, keuzes.
     Bereik: alle versies (9.3.0, 9.4.0, 9.4.1-draft). Geen zelfstandig schema: gebruik schematron/nl-<versie>.sch. -->
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" queryBinding="xslt2">
  <sch:pattern id="XSD.structuur.alle">
    <sch:rule context="/netex:PublicationDelivery/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="/netex:PublicationDelivery">
      <sch:assert id="XSD.publicationDelivery.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:PublicationTimestamp or self::netex:ParticipantRef or self::netex:Description or self::netex:dataObjects)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:PublicationTimestamp or self::netex:ParticipantRef or self::netex:Description or self::netex:dataObjects)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.publicationDelivery.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.publicationDelivery.min.PublicationTimestamp" diagnostics="opl.min" test="exists(netex:PublicationTimestamp)"><sch:name/> mist het verplichte element PublicationTimestamp</sch:assert>
      <sch:assert id="XSD.publicationDelivery.max.PublicationTimestamp" diagnostics="opl.max" test="count(netex:PublicationTimestamp) &lt;= 1"><sch:name/> bevat element PublicationTimestamp vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.publicationDelivery.min.ParticipantRef" diagnostics="opl.min" test="exists(netex:ParticipantRef)"><sch:name/> mist het verplichte element ParticipantRef</sch:assert>
      <sch:assert id="XSD.publicationDelivery.max.ParticipantRef" diagnostics="opl.max" test="count(netex:ParticipantRef) &lt;= 1"><sch:name/> bevat element ParticipantRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.publicationDelivery.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.publicationDelivery.min.dataObjects" diagnostics="opl.min" test="exists(netex:dataObjects)"><sch:name/> mist het verplichte element dataObjects</sch:assert>
      <sch:assert id="XSD.publicationDelivery.max.dataObjects" diagnostics="opl.max" test="count(netex:dataObjects) &lt;= 1"><sch:name/> bevat element dataObjects vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.publicationDelivery.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:PublicationTimestamp or self::netex:ParticipantRef or self::netex:Description or self::netex:dataObjects] return concat(local-name($c), ' '), ''), '^(?:PublicationTimestamp ParticipantRef (?:Description )?dataObjects )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:PublicationTimestamp or self::netex:ParticipantRef or self::netex:Description or self::netex:dataObjects] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Authority/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Block/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Block/netex:EndPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Block/netex:StartPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Block/netex:dayTypes">
      <sch:assert id="XSD.journeyDayTypes.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:DayTypeRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:DayTypeRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.journeyDayTypes.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.journeyDayTypes.min.DayTypeRef" diagnostics="opl.min" test="exists(netex:DayTypeRef)"><sch:name/> mist het verplichte element DayTypeRef</sch:assert>
      <sch:assert id="XSD.journeyDayTypes.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:DayTypeRef] return concat(local-name($c), ' '), ''), '^(?:(?:DayTypeRef )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:DayTypeRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Branding/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Codespace/netex:Description">
      <sch:assert id="XSD.string.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:CompositeFrame/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:CompositeFrame/netex:FrameDefaults">
      <sch:assert id="XSD.VersionFrameDefaultsStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:DefaultCodespaceRef or self::netex:DefaultDataSourceRef or self::netex:DefaultResponsibilitySetRef or self::netex:DefaultLocale or self::netex:DefaultLocationSystem or self::netex:DefaultSystemOfUnits or self::netex:DefaultCurrency)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:DefaultCodespaceRef or self::netex:DefaultDataSourceRef or self::netex:DefaultResponsibilitySetRef or self::netex:DefaultLocale or self::netex:DefaultLocationSystem or self::netex:DefaultSystemOfUnits or self::netex:DefaultCurrency)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionFrameDefaultsStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionFrameDefaultsStructure.min.DefaultCodespaceRef" diagnostics="opl.min" test="exists(netex:DefaultCodespaceRef)"><sch:name/> mist het verplichte element DefaultCodespaceRef</sch:assert>
      <sch:assert id="XSD.VersionFrameDefaultsStructure.max.DefaultCodespaceRef" diagnostics="opl.max" test="count(netex:DefaultCodespaceRef) &lt;= 1"><sch:name/> bevat element DefaultCodespaceRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.VersionFrameDefaultsStructure.max.DefaultDataSourceRef" diagnostics="opl.max" test="count(netex:DefaultDataSourceRef) &lt;= 1"><sch:name/> bevat element DefaultDataSourceRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.VersionFrameDefaultsStructure.max.DefaultResponsibilitySetRef" diagnostics="opl.max" test="count(netex:DefaultResponsibilitySetRef) &lt;= 1"><sch:name/> bevat element DefaultResponsibilitySetRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.VersionFrameDefaultsStructure.max.DefaultLocale" diagnostics="opl.max" test="count(netex:DefaultLocale) &lt;= 1"><sch:name/> bevat element DefaultLocale vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.VersionFrameDefaultsStructure.max.DefaultLocationSystem" diagnostics="opl.max" test="count(netex:DefaultLocationSystem) &lt;= 1"><sch:name/> bevat element DefaultLocationSystem vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.VersionFrameDefaultsStructure.max.DefaultSystemOfUnits" diagnostics="opl.max" test="count(netex:DefaultSystemOfUnits) &lt;= 1"><sch:name/> bevat element DefaultSystemOfUnits vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.VersionFrameDefaultsStructure.max.DefaultCurrency" diagnostics="opl.max" test="count(netex:DefaultCurrency) &lt;= 1"><sch:name/> bevat element DefaultCurrency vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.VersionFrameDefaultsStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:DefaultCodespaceRef or self::netex:DefaultDataSourceRef or self::netex:DefaultResponsibilitySetRef or self::netex:DefaultLocale or self::netex:DefaultLocationSystem or self::netex:DefaultSystemOfUnits or self::netex:DefaultCurrency] return concat(local-name($c), ' '), ''), '^(?:DefaultCodespaceRef (?:DefaultDataSourceRef )?(?:DefaultResponsibilitySetRef )?(?:DefaultLocale )?(?:DefaultLocationSystem )?(?:DefaultSystemOfUnits )?(?:DefaultCurrency )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:DefaultCodespaceRef or self::netex:DefaultDataSourceRef or self::netex:DefaultResponsibilitySetRef or self::netex:DefaultLocale or self::netex:DefaultLocationSystem or self::netex:DefaultSystemOfUnits or self::netex:DefaultCurrency] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:CompositeFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-composite.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-composite.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-composite.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:CompositeFrame/netex:ValidBetween">
      <sch:assert id="XSD.ValidBetween.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:FromDate or self::netex:ToDate)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:FromDate or self::netex:ToDate)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.ValidBetween.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.ValidBetween.min.FromDate" diagnostics="opl.min" test="exists(netex:FromDate)"><sch:name/> mist het verplichte element FromDate</sch:assert>
      <sch:assert id="XSD.ValidBetween.max.FromDate" diagnostics="opl.max" test="count(netex:FromDate) &lt;= 1"><sch:name/> bevat element FromDate vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.ValidBetween.min.ToDate" diagnostics="opl.min" test="exists(netex:ToDate)"><sch:name/> mist het verplichte element ToDate</sch:assert>
      <sch:assert id="XSD.ValidBetween.max.ToDate" diagnostics="opl.max" test="count(netex:ToDate) &lt;= 1"><sch:name/> bevat element ToDate vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.ValidBetween.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:FromDate or self::netex:ToDate] return concat(local-name($c), ' '), ''), '^(?:FromDate ToDate )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:FromDate or self::netex:ToDate] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DataSource/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DeadRun/netex:Monitored">
      <sch:assert id="XSD.boolean.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DeadRun/netex:dayTypes">
      <sch:assert id="XSD.journeyDayTypes.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:DayTypeRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:DayTypeRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.journeyDayTypes.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.journeyDayTypes.min.DayTypeRef" diagnostics="opl.min" test="exists(netex:DayTypeRef)"><sch:name/> mist het verplichte element DayTypeRef</sch:assert>
      <sch:assert id="XSD.journeyDayTypes.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:DayTypeRef] return concat(local-name($c), ' '), ''), '^(?:(?:DayTypeRef )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:DayTypeRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DeadRunJourneyPattern/netex:pointsInSequence">
      <sch:assert id="XSD.pointsInSequence.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:StopPointInJourneyPattern or self::netex:TimingPointInJourneyPattern)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:StopPointInJourneyPattern or self::netex:TimingPointInJourneyPattern)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.pointsInSequence.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.pointsInSequence.keuze.min" diagnostics="opl.keuze.min" test="exists(netex:StopPointInJourneyPattern | netex:TimingPointInJourneyPattern)"><sch:name/> moet een van de volgende elementen bevatten: StopPointInJourneyPattern | TimingPointInJourneyPattern</sch:assert>
      <sch:assert id="XSD.pointsInSequence.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:StopPointInJourneyPattern or self::netex:TimingPointInJourneyPattern] return concat(local-name($c), ' '), ''), '^(?:(?:(?:StopPointInJourneyPattern |TimingPointInJourneyPattern )){2,})$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:StopPointInJourneyPattern or self::netex:TimingPointInJourneyPattern] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DestinationDisplay/netex:vias">
      <sch:assert id="XSD.vias.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Via)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Via)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.vias.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.vias.min.Via" diagnostics="opl.min" test="exists(netex:Via)"><sch:name/> mist het verplichte element Via</sch:assert>
      <sch:assert id="XSD.vias.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Via] return concat(local-name($c), ' '), ''), '^(?:(?:Via )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Via] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DestinationDisplayVariant/netex:Extensions">
      <sch:assert id="XSD.extensionMaxLength.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:MaxLength)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:MaxLength)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.extensionMaxLength.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.extensionMaxLength.min.MaxLength" diagnostics="opl.min" test="exists(netex:MaxLength)"><sch:name/> mist het verplichte element MaxLength</sch:assert>
      <sch:assert id="XSD.extensionMaxLength.max.MaxLength" diagnostics="opl.max" test="count(netex:MaxLength) &lt;= 1"><sch:name/> bevat element MaxLength vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.extensionMaxLength.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:MaxLength] return concat(local-name($c), ' '), ''), '^(?:MaxLength )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:MaxLength] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DestinationDisplayVariant/netex:vias">
      <sch:assert id="XSD.vias.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Via)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Via)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.vias.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.vias.min.Via" diagnostics="opl.min" test="exists(netex:Via)"><sch:name/> mist het verplichte element Via</sch:assert>
      <sch:assert id="XSD.vias.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Via] return concat(local-name($c), ' '), ''), '^(?:(?:Via )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Via] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleArea/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleArea/netex:members">
      <sch:assert id="XSD.members.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleRoute/netex:pointsInSequence">
      <sch:assert id="XSD.pointsInSequence.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:PointOnRoute)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:PointOnRoute)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.pointsInSequence.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.pointsInSequence.min.PointOnRoute" diagnostics="opl.min" test="count(netex:PointOnRoute) >= 2"><sch:name/> mist het verplichte element PointOnRoute</sch:assert>
      <sch:assert id="XSD.pointsInSequence.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:PointOnRoute] return concat(local-name($c), ' '), ''), '^(?:(?:PointOnRoute ){2,})$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:PointOnRoute] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleStopPlace/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleStopPlace/netex:PublicCode">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:GeneralFrame/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:GeneralFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-general.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-general.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-general.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:GeneralFrame/netex:members">
      <sch:assert id="XSD.members.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:ValueSet or self::netex:TariffZone or self::netex:Authority or self::netex:Network or self::netex:TransportAdministrativeZone)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:ValueSet or self::netex:TariffZone or self::netex:Authority or self::netex:Network or self::netex:TransportAdministrativeZone)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.members.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.members.keuze.min" diagnostics="opl.keuze.min" test="exists(netex:ValueSet | netex:TariffZone | netex:Authority | netex:Network | netex:TransportAdministrativeZone)"><sch:name/> moet een van de volgende elementen bevatten: ValueSet | TariffZone | Authority | Network</sch:assert>
      <sch:assert id="XSD.members.keuze.max" diagnostics="opl.keuze.max" test="((if (netex:ValueSet) then 1 else 0) + (if (netex:TariffZone) then 1 else 0) + (if (netex:Authority) then 1 else 0) + (if (netex:Network | netex:TransportAdministrativeZone) then 1 else 0)) &lt;= 1"><sch:name/> mag maar een van de volgende alternatieven bevatten: ValueSet | TariffZone | Authority | Network</sch:assert>
      <sch:assert id="XSD.members.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:ValueSet or self::netex:TariffZone or self::netex:Authority or self::netex:Network or self::netex:TransportAdministrativeZone] return concat(local-name($c), ' '), ''), '^(?:(?:(?:ValueSet )+|(?:TariffZone )+|(?:Authority )+|(?:Network TransportAdministrativeZone )+))$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:ValueSet or self::netex:TariffZone or self::netex:Authority or self::netex:Network or self::netex:TransportAdministrativeZone] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:GroupOfLines/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:GroupOfLines/netex:GroupOfLinesType">
      <sch:assert id="XSD.GroupOfLinesTypeEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:GroupOfLines/netex:members">
      <sch:assert id="XSD.members.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:LineRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:LineRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.members.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.members.min.LineRef" diagnostics="opl.min" test="exists(netex:LineRef)"><sch:name/> mist het verplichte element LineRef</sch:assert>
      <sch:assert id="XSD.members.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:LineRef] return concat(local-name($c), ' '), ''), '^(?:(?:LineRef )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:LineRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:HailAndRideArea/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:HailAndRideArea/netex:EndPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:HailAndRideArea/netex:StartPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:HeadwayJourneyGroup/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:InfrastructureFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-infra.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-infra.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-infra.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Line/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Line/netex:Monitored">
      <sch:assert id="XSD.boolean.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Line/netex:PublicCode">
      <sch:assert id="XSD.normalizedString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Network/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Network/netex:GroupOfLinesType">
      <sch:assert id="XSD.GroupOfLinesTypeEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Operator/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ResourceFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-resource.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-resource.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-resource.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RhythmicalJourneyGroup/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RhythmicalJourneyGroup/netex:timebands">
      <sch:assert id="XSD.timebands.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:TimebandRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:TimebandRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.timebands.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.timebands.min.TimebandRef" diagnostics="opl.min" test="exists(netex:TimebandRef)"><sch:name/> mist het verplichte element TimebandRef</sch:assert>
      <sch:assert id="XSD.timebands.max.TimebandRef" diagnostics="opl.max" test="count(netex:TimebandRef) &lt;= 1"><sch:name/> bevat element TimebandRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.timebands.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:TimebandRef] return concat(local-name($c), ' '), ''), '^(?:TimebandRef )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:TimebandRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Route/netex:pointsInSequence">
      <sch:assert id="XSD.pointsInSequence.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:PointOnRoute)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:PointOnRoute)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.pointsInSequence.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.pointsInSequence.min.PointOnRoute" diagnostics="opl.min" test="count(netex:PointOnRoute) >= 2"><sch:name/> mist het verplichte element PointOnRoute</sch:assert>
      <sch:assert id="XSD.pointsInSequence.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:PointOnRoute] return concat(local-name($c), ' '), ''), '^(?:(?:PointOnRoute ){2,})$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:PointOnRoute] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RouteLink/netex:FromPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RouteLink/netex:ToPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ScheduledStopPoint/netex:TopographicPlaceView">
      <sch:assert id="XSD.TopographicPlaceView.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.TopographicPlaceView.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.TopographicPlaceView.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.TopographicPlaceView.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.TopographicPlaceView.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name] return concat(local-name($c), ' '), ''), '^(?:Name )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ScheduledStopPoint/netex:stopAreas">
      <sch:assert id="XSD.stopAreas.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:StopAreaRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:StopAreaRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.stopAreas.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.stopAreas.min.StopAreaRef" diagnostics="opl.min" test="exists(netex:StopAreaRef)"><sch:name/> mist het verplichte element StopAreaRef</sch:assert>
      <sch:assert id="XSD.stopAreas.max.StopAreaRef" diagnostics="opl.max" test="count(netex:StopAreaRef) &lt;= 1"><sch:name/> bevat element StopAreaRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.stopAreas.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:StopAreaRef] return concat(local-name($c), ' '), ''), '^(?:StopAreaRef )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:StopAreaRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceCalendarFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-calendar.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-calendar.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-calendar.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceCalendarFrame/netex:dayTypes">
      <sch:assert id="XSD.dayTypes.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:DayType)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:DayType)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.dayTypes.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.dayTypes.min.DayType" diagnostics="opl.min" test="exists(netex:DayType)"><sch:name/> mist het verplichte element DayType</sch:assert>
      <sch:assert id="XSD.dayTypes.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:DayType] return concat(local-name($c), ' '), ''), '^(?:(?:DayType )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:DayType] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceCalendarFrame/netex:timebands">
      <sch:assert id="XSD.timebands.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Timeband)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Timeband)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.timebands.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.timebands.min.Timeband" diagnostics="opl.min" test="exists(netex:Timeband)"><sch:name/> mist het verplichte element Timeband</sch:assert>
      <sch:assert id="XSD.timebands.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Timeband] return concat(local-name($c), ' '), ''), '^(?:(?:Timeband )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Timeband] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceFrame/netex:FrameDefaults">
      <sch:assert id="XSD.VersionFrameDefaultsStructure-service.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:DefaultResponsibilitySetRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:DefaultResponsibilitySetRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionFrameDefaultsStructure-service.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionFrameDefaultsStructure-service.max.DefaultResponsibilitySetRef" diagnostics="opl.max" test="count(netex:DefaultResponsibilitySetRef) &lt;= 1"><sch:name/> bevat element DefaultResponsibilitySetRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.VersionFrameDefaultsStructure-service.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:DefaultResponsibilitySetRef] return concat(local-name($c), ' '), ''), '^(?:(?:DefaultResponsibilitySetRef )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:DefaultResponsibilitySetRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-service.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-service.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-service.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceFrame/netex:stopAreas">
      <sch:assert id="XSD.stopAreas.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:StopArea)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:StopArea)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.stopAreas.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.stopAreas.min.StopArea" diagnostics="opl.min" test="exists(netex:StopArea)"><sch:name/> mist het verplichte element StopArea</sch:assert>
      <sch:assert id="XSD.stopAreas.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:StopArea] return concat(local-name($c), ' '), ''), '^(?:(?:StopArea )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:StopArea] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourney/netex:Monitored">
      <sch:assert id="XSD.boolean.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourney/netex:dayTypes">
      <sch:assert id="XSD.journeyDayTypes.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:DayTypeRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:DayTypeRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.journeyDayTypes.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.journeyDayTypes.min.DayTypeRef" diagnostics="opl.min" test="exists(netex:DayTypeRef)"><sch:name/> mist het verplichte element DayTypeRef</sch:assert>
      <sch:assert id="XSD.journeyDayTypes.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:DayTypeRef] return concat(local-name($c), ' '), ''), '^(?:(?:DayTypeRef )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:DayTypeRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourneyInterchange/netex:FromPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourneyInterchange/netex:ToPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourneyPattern/netex:pointsInSequence">
      <sch:assert id="XSD.pointsInSequence.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:StopPointInJourneyPattern or self::netex:TimingPointInJourneyPattern)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:StopPointInJourneyPattern or self::netex:TimingPointInJourneyPattern)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.pointsInSequence.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.pointsInSequence.keuze.min" diagnostics="opl.keuze.min" test="exists(netex:StopPointInJourneyPattern | netex:TimingPointInJourneyPattern)"><sch:name/> moet een van de volgende elementen bevatten: StopPointInJourneyPattern | TimingPointInJourneyPattern</sch:assert>
      <sch:assert id="XSD.pointsInSequence.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:StopPointInJourneyPattern or self::netex:TimingPointInJourneyPattern] return concat(local-name($c), ' '), ''), '^(?:(?:(?:StopPointInJourneyPattern |TimingPointInJourneyPattern )){2,})$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:StopPointInJourneyPattern or self::netex:TimingPointInJourneyPattern] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SiteFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-site.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-site.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-site.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StopArea/netex:PublicCode">
      <sch:assert id="XSD.normalizedString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StopArea/netex:TopographicPlaceView">
      <sch:assert id="XSD.TopographicPlaceView.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.TopographicPlaceView.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.TopographicPlaceView.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.TopographicPlaceView.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.TopographicPlaceView.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name] return concat(local-name($c), ' '), ''), '^(?:Name )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TariffZone/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimetableFrame/netex:Monitored">
      <sch:assert id="XSD.boolean.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimetableFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-timetable.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-timetable.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-timetable.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimingLink/netex:FromPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-optional-class.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-optional-class.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-optional-class.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimingLink/netex:ToPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-optional-class.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-optional-class.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-optional-class.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TransportAdministrativeZone/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfActivation/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfEntity/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfEquipment/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfFrame/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfProductCategory/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfResponsibilityRole/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfService/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ValueSet/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Vehicle/netex:ValidBetween">
      <sch:assert id="XSD.ValidBetween.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:FromDate or self::netex:ToDate)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:FromDate or self::netex:ToDate)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.ValidBetween.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.ValidBetween.min.FromDate" diagnostics="opl.min" test="exists(netex:FromDate)"><sch:name/> mist het verplichte element FromDate</sch:assert>
      <sch:assert id="XSD.ValidBetween.max.FromDate" diagnostics="opl.max" test="count(netex:FromDate) &lt;= 1"><sch:name/> bevat element FromDate vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.ValidBetween.max.ToDate" diagnostics="opl.max" test="count(netex:ToDate) &lt;= 1"><sch:name/> bevat element ToDate vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.ValidBetween.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:FromDate or self::netex:ToDate] return concat(local-name($c), ' '), ''), '^(?:FromDate (?:ToDate )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:FromDate or self::netex:ToDate] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:VehicleScheduleFrame/netex:TypeOfFrameRef">
      <sch:assert id="XSD.TypeOfFrameRefStructure-vehicle.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-vehicle.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.TypeOfFrameRefStructure-vehicle.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:VehicleType/netex:Description">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:VehicleType/netex:Extensions">
      <sch:assert id="XSD.extensionTypeOfProductCategory.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:TypeOfProductCategoryRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:TypeOfProductCategoryRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.extensionTypeOfProductCategory.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.extensionTypeOfProductCategory.min.TypeOfProductCategoryRef" diagnostics="opl.min" test="exists(netex:TypeOfProductCategoryRef)"><sch:name/> mist het verplichte element TypeOfProductCategoryRef</sch:assert>
      <sch:assert id="XSD.extensionTypeOfProductCategory.max.TypeOfProductCategoryRef" diagnostics="opl.max" test="count(netex:TypeOfProductCategoryRef) &lt;= 1"><sch:name/> bevat element TypeOfProductCategoryRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.extensionTypeOfProductCategory.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:TypeOfProductCategoryRef] return concat(local-name($c), ' '), ''), '^(?:TypeOfProductCategoryRef )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:TypeOfProductCategoryRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Via/netex:Extensions">
      <sch:assert id="XSD.extensionViaOrder.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:ViaOrder)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:ViaOrder)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.extensionViaOrder.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.extensionViaOrder.min.ViaOrder" diagnostics="opl.min" test="exists(netex:ViaOrder)"><sch:name/> mist het verplichte element ViaOrder</sch:assert>
      <sch:assert id="XSD.extensionViaOrder.max.ViaOrder" diagnostics="opl.max" test="count(netex:ViaOrder) &lt;= 1"><sch:name/> bevat element ViaOrder vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.extensionViaOrder.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:ViaOrder] return concat(local-name($c), ' '), ''), '^(?:ViaOrder )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:ViaOrder] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="/*[not(self::netex:PublicationDelivery)]">
      <sch:assert id="XSD.root" diagnostics="opl.root" test="false()">het hoofdelement moet PublicationDelivery (NeTEx) zijn, niet <sch:name/></sch:assert>
    </sch:rule>
    <sch:rule context="gml:LineString">
      <sch:assert id="XSD.LineString.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::gml:posList)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::gml:posList)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.LineString.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.LineString.min.posList" diagnostics="opl.min" test="exists(gml:posList)"><sch:name/> mist het verplichte element posList</sch:assert>
      <sch:assert id="XSD.LineString.max.posList" diagnostics="opl.max" test="count(gml:posList) &lt;= 1"><sch:name/> bevat element posList vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.LineString.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::gml:posList] return concat(local-name($c), ' '), ''), '^(?:posList )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::gml:posList] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="gml:LinearRing">
      <sch:assert id="XSD.LinearRing.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::gml:posList)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::gml:posList)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.LinearRing.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.LinearRing.min.posList" diagnostics="opl.min" test="exists(gml:posList)"><sch:name/> mist het verplichte element posList</sch:assert>
      <sch:assert id="XSD.LinearRing.max.posList" diagnostics="opl.max" test="count(gml:posList) &lt;= 1"><sch:name/> bevat element posList vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.LinearRing.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::gml:posList] return concat(local-name($c), ' '), ''), '^(?:posList )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::gml:posList] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="gml:Polygon">
      <sch:assert id="XSD.Polygon.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.Polygon.min.exterior" diagnostics="opl.min" test="exists(gml:exterior)"><sch:name/> mist het verplichte element exterior</sch:assert>
      <sch:assert id="XSD.Polygon.max.exterior" diagnostics="opl.max" test="count(gml:exterior) &lt;= 1"><sch:name/> bevat element exterior vaker dan toegestaan (1x)</sch:assert>
    </sch:rule>
    <sch:rule context="gml:exterior">
      <sch:assert id="XSD.LinearRingType.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::gml:LinearRing)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::gml:LinearRing)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.LinearRingType.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.LinearRingType.min.LinearRing" diagnostics="opl.min" test="exists(gml:LinearRing)"><sch:name/> mist het verplichte element LinearRing</sch:assert>
      <sch:assert id="XSD.LinearRingType.max.LinearRing" diagnostics="opl.max" test="count(gml:LinearRing) &lt;= 1"><sch:name/> bevat element LinearRing vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.LinearRingType.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::gml:LinearRing] return concat(local-name($c), ' '), ''), '^(?:LinearRing )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::gml:LinearRing] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="gml:pos">
      <sch:assert id="XSD.pos.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="gml:posList">
      <sch:assert id="XSD.posList.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:AccessibilityAssessment">
      <sch:assert id="XSD.accessibilityAssessment.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:MobilityImpairedAccess or self::netex:limitations or self::netex:Comment)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:MobilityImpairedAccess or self::netex:limitations or self::netex:Comment)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.accessibilityAssessment.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.accessibilityAssessment.min.MobilityImpairedAccess" diagnostics="opl.min" test="exists(netex:MobilityImpairedAccess)"><sch:name/> mist het verplichte element MobilityImpairedAccess</sch:assert>
      <sch:assert id="XSD.accessibilityAssessment.max.MobilityImpairedAccess" diagnostics="opl.max" test="count(netex:MobilityImpairedAccess) &lt;= 1"><sch:name/> bevat element MobilityImpairedAccess vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.accessibilityAssessment.max.limitations" diagnostics="opl.max" test="count(netex:limitations) &lt;= 1"><sch:name/> bevat element limitations vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.accessibilityAssessment.max.Comment" diagnostics="opl.max" test="count(netex:Comment) &lt;= 1"><sch:name/> bevat element Comment vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.accessibilityAssessment.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:MobilityImpairedAccess or self::netex:limitations or self::netex:Comment] return concat(local-name($c), ' '), ''), '^(?:MobilityImpairedAccess (?:limitations )?(?:Comment )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:MobilityImpairedAccess or self::netex:limitations or self::netex:Comment] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:AccessibilityLimitation">
      <sch:assert id="XSD.accessibilityLimitationStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:WheelchairAccess or self::netex:StepFreeAccess or self::netex:EscalatorFreeAccess or self::netex:LiftFreeAccess)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:WheelchairAccess or self::netex:StepFreeAccess or self::netex:EscalatorFreeAccess or self::netex:LiftFreeAccess)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.accessibilityLimitationStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.accessibilityLimitationStructure.min.WheelchairAccess" diagnostics="opl.min" test="exists(netex:WheelchairAccess)"><sch:name/> mist het verplichte element WheelchairAccess</sch:assert>
      <sch:assert id="XSD.accessibilityLimitationStructure.max.WheelchairAccess" diagnostics="opl.max" test="count(netex:WheelchairAccess) &lt;= 1"><sch:name/> bevat element WheelchairAccess vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.accessibilityLimitationStructure.max.StepFreeAccess" diagnostics="opl.max" test="count(netex:StepFreeAccess) &lt;= 1"><sch:name/> bevat element StepFreeAccess vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.accessibilityLimitationStructure.max.EscalatorFreeAccess" diagnostics="opl.max" test="count(netex:EscalatorFreeAccess) &lt;= 1"><sch:name/> bevat element EscalatorFreeAccess vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.accessibilityLimitationStructure.max.LiftFreeAccess" diagnostics="opl.max" test="count(netex:LiftFreeAccess) &lt;= 1"><sch:name/> bevat element LiftFreeAccess vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.accessibilityLimitationStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:WheelchairAccess or self::netex:StepFreeAccess or self::netex:EscalatorFreeAccess or self::netex:LiftFreeAccess] return concat(local-name($c), ' '), ''), '^(?:WheelchairAccess (?:StepFreeAccess )?(?:EscalatorFreeAccess )?(?:LiftFreeAccess )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:WheelchairAccess or self::netex:StepFreeAccess or self::netex:EscalatorFreeAccess or self::netex:LiftFreeAccess] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ActivationPoint">
      <sch:assert id="XSD.activationPoint.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:privateCodes or self::netex:Location or self::netex:TypeOfActivationRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:privateCodes or self::netex:Location or self::netex:TypeOfActivationRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.activationPoint.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.activationPoint.max.privateCodes" diagnostics="opl.max" test="count(netex:privateCodes) &lt;= 1"><sch:name/> bevat element privateCodes vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.activationPoint.max.Location" diagnostics="opl.max" test="count(netex:Location) &lt;= 1"><sch:name/> bevat element Location vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.activationPoint.min.TypeOfActivationRef" diagnostics="opl.min" test="exists(netex:TypeOfActivationRef)"><sch:name/> mist het verplichte element TypeOfActivationRef</sch:assert>
      <sch:assert id="XSD.activationPoint.max.TypeOfActivationRef" diagnostics="opl.max" test="count(netex:TypeOfActivationRef) &lt;= 1"><sch:name/> bevat element TypeOfActivationRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.activationPoint.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:privateCodes or self::netex:Location or self::netex:TypeOfActivationRef] return concat(local-name($c), ' '), ''), '^(?:(?:privateCodes )?(?:Location )?TypeOfActivationRef )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:privateCodes or self::netex:Location or self::netex:TypeOfActivationRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ActivationPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:AlightingUse">
      <sch:assert id="XSD.boolean.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Authority">
      <sch:assert id="XSD.authority.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:ShortName or self::netex:Description)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:ShortName or self::netex:Description)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.authority.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.authority.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.authority.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.authority.min.ShortName" diagnostics="opl.min" test="exists(netex:ShortName)"><sch:name/> mist het verplichte element ShortName</sch:assert>
      <sch:assert id="XSD.authority.max.ShortName" diagnostics="opl.max" test="count(netex:ShortName) &lt;= 1"><sch:name/> bevat element ShortName vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.authority.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.authority.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:Description] return concat(local-name($c), ' '), ''), '^(?:Name ShortName (?:Description )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:Description] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:AuthorityRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:AvailabilityCondition">
      <sch:assert id="XSD.availabilityCondition.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.availabilityCondition.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.availabilityCondition.min.FromDate" diagnostics="opl.min" test="exists(netex:FromDate)"><sch:name/> mist het verplichte element FromDate</sch:assert>
      <sch:assert id="XSD.availabilityCondition.max.FromDate" diagnostics="opl.max" test="count(netex:FromDate) &lt;= 1"><sch:name/> bevat element FromDate vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.availabilityCondition.min.ToDate" diagnostics="opl.min" test="exists(netex:ToDate)"><sch:name/> mist het verplichte element ToDate</sch:assert>
      <sch:assert id="XSD.availabilityCondition.max.ToDate" diagnostics="opl.max" test="count(netex:ToDate) &lt;= 1"><sch:name/> bevat element ToDate vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.availabilityCondition.max.IsAvailable" diagnostics="opl.max" test="count(netex:IsAvailable) &lt;= 1"><sch:name/> bevat element IsAvailable vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.availabilityCondition.min.ValidDayBits" diagnostics="opl.min" test="exists(netex:ValidDayBits)"><sch:name/> mist het verplichte element ValidDayBits</sch:assert>
      <sch:assert id="XSD.availabilityCondition.max.ValidDayBits" diagnostics="opl.max" test="count(netex:ValidDayBits) &lt;= 1"><sch:name/> bevat element ValidDayBits vaker dan toegestaan (1x)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:AvailabilityConditionRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Block">
      <sch:assert id="XSD.block.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:validityConditions or self::netex:privateCodes or self::netex:Name or self::netex:Description or self::netex:PreparationDuration or self::netex:StartTime or self::netex:StartTimeDayOffset or self::netex:FinishingDuration or self::netex:EndTime or self::netex:EndTimeDayOffset or self::netex:dayTypes or self::netex:VehicleTypeRef or self::netex:StartPointRef or self::netex:EndPointRef or self::netex:journeys)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:validityConditions or self::netex:privateCodes or self::netex:Name or self::netex:Description or self::netex:PreparationDuration or self::netex:StartTime or self::netex:StartTimeDayOffset or self::netex:FinishingDuration or self::netex:EndTime or self::netex:EndTimeDayOffset or self::netex:dayTypes or self::netex:VehicleTypeRef or self::netex:StartPointRef or self::netex:EndPointRef or self::netex:journeys)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.block.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.block.max.validityConditions" diagnostics="opl.max" test="count(netex:validityConditions) &lt;= 1"><sch:name/> bevat element validityConditions vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.block.max.privateCodes" diagnostics="opl.max" test="count(netex:privateCodes) &lt;= 1"><sch:name/> bevat element privateCodes vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.block.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.block.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.block.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.block.max.PreparationDuration" diagnostics="opl.max" test="count(netex:PreparationDuration) &lt;= 1"><sch:name/> bevat element PreparationDuration vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.block.max.StartTime" diagnostics="opl.max" test="count(netex:StartTime) &lt;= 1"><sch:name/> bevat element StartTime vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.block.max.StartTimeDayOffset" diagnostics="opl.max" test="count(netex:StartTimeDayOffset) &lt;= 1"><sch:name/> bevat element StartTimeDayOffset vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.block.max.FinishingDuration" diagnostics="opl.max" test="count(netex:FinishingDuration) &lt;= 1"><sch:name/> bevat element FinishingDuration vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.block.max.EndTime" diagnostics="opl.max" test="count(netex:EndTime) &lt;= 1"><sch:name/> bevat element EndTime vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.block.max.EndTimeDayOffset" diagnostics="opl.max" test="count(netex:EndTimeDayOffset) &lt;= 1"><sch:name/> bevat element EndTimeDayOffset vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.block.max.dayTypes" diagnostics="opl.max" test="count(netex:dayTypes) &lt;= 1"><sch:name/> bevat element dayTypes vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.block.max.VehicleTypeRef" diagnostics="opl.max" test="count(netex:VehicleTypeRef) &lt;= 1"><sch:name/> bevat element VehicleTypeRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.block.max.StartPointRef" diagnostics="opl.max" test="count(netex:StartPointRef) &lt;= 1"><sch:name/> bevat element StartPointRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.block.max.EndPointRef" diagnostics="opl.max" test="count(netex:EndPointRef) &lt;= 1"><sch:name/> bevat element EndPointRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.block.max.journeys" diagnostics="opl.max" test="count(netex:journeys) &lt;= 1"><sch:name/> bevat element journeys vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.block.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:validityConditions or self::netex:privateCodes or self::netex:Name or self::netex:Description or self::netex:PreparationDuration or self::netex:StartTime or self::netex:StartTimeDayOffset or self::netex:FinishingDuration or self::netex:EndTime or self::netex:EndTimeDayOffset or self::netex:dayTypes or self::netex:VehicleTypeRef or self::netex:StartPointRef or self::netex:EndPointRef or self::netex:journeys] return concat(local-name($c), ' '), ''), '^(?:(?:validityConditions )?(?:privateCodes )?Name (?:Description )?(?:PreparationDuration )?(?:StartTime )?(?:StartTimeDayOffset )?(?:FinishingDuration )?(?:EndTime )?(?:EndTimeDayOffset )?(?:dayTypes )?(?:VehicleTypeRef )?(?:StartPointRef )?(?:EndPointRef )?(?:journeys )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:validityConditions or self::netex:privateCodes or self::netex:Name or self::netex:Description or self::netex:PreparationDuration or self::netex:StartTime or self::netex:StartTimeDayOffset or self::netex:FinishingDuration or self::netex:EndTime or self::netex:EndTimeDayOffset or self::netex:dayTypes or self::netex:VehicleTypeRef or self::netex:StartPointRef or self::netex:EndPointRef or self::netex:journeys] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BoardingHeight">
      <sch:assert id="XSD.LengthType.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BoardingUse">
      <sch:assert id="XSD.boolean.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BookWhen">
      <sch:assert id="XSD.PurchaseWhenEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BookingAccess">
      <sch:assert id="XSD.BookingAccessEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BookingContact">
      <sch:assert id="XSD.contactStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:ContactPerson or self::netex:Email or self::netex:Phone or self::netex:Url or self::netex:FurtherDetails)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:ContactPerson or self::netex:Email or self::netex:Phone or self::netex:Url or self::netex:FurtherDetails)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.contactStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.contactStructure.max.ContactPerson" diagnostics="opl.max" test="count(netex:ContactPerson) &lt;= 1"><sch:name/> bevat element ContactPerson vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.contactStructure.max.Email" diagnostics="opl.max" test="count(netex:Email) &lt;= 1"><sch:name/> bevat element Email vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.contactStructure.max.Phone" diagnostics="opl.max" test="count(netex:Phone) &lt;= 1"><sch:name/> bevat element Phone vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.contactStructure.max.Url" diagnostics="opl.max" test="count(netex:Url) &lt;= 1"><sch:name/> bevat element Url vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.contactStructure.max.FurtherDetails" diagnostics="opl.max" test="count(netex:FurtherDetails) &lt;= 1"><sch:name/> bevat element FurtherDetails vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.contactStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:ContactPerson or self::netex:Email or self::netex:Phone or self::netex:Url or self::netex:FurtherDetails] return concat(local-name($c), ' '), ''), '^(?:(?:ContactPerson )?(?:Email )?(?:Phone )?(?:Url )?(?:FurtherDetails )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:ContactPerson or self::netex:Email or self::netex:Phone or self::netex:Url or self::netex:FurtherDetails] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BookingMethods">
      <sch:assert id="XSD.BookingMethodListOfEnumerations.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BookingNote">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BookingUrl">
      <sch:assert id="XSD.websiteURI.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Branding">
      <sch:assert id="XSD.branding.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:Description or self::netex:Image or self::netex:Url or self::netex:Presentation)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:Description or self::netex:Image or self::netex:Url or self::netex:Presentation)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.branding.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.branding.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.branding.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.branding.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.branding.max.Image" diagnostics="opl.max" test="count(netex:Image) &lt;= 1"><sch:name/> bevat element Image vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.branding.max.Url" diagnostics="opl.max" test="count(netex:Url) &lt;= 1"><sch:name/> bevat element Url vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.branding.max.Presentation" diagnostics="opl.max" test="count(netex:Presentation) &lt;= 1"><sch:name/> bevat element Presentation vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.branding.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:Description or self::netex:Image or self::netex:Url or self::netex:Presentation] return concat(local-name($c), ' '), ''), '^(?:Name (?:Description )?(?:Image )?(?:Url )?(?:Presentation )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:Description or self::netex:Image or self::netex:Url or self::netex:Presentation] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BrandingRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BusSubmode">
      <sch:assert id="XSD.BusSubmodeEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:BuyWhen">
      <sch:assert id="XSD.PurchaseMomentListOfEnumerations.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:CoachSubmode">
      <sch:assert id="XSD.CoachSubmodeEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Codespace">
      <sch:assert id="XSD.codespace.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Xmlns or self::netex:XmlnsUrl or self::netex:Description)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Xmlns or self::netex:XmlnsUrl or self::netex:Description)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.codespace.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.codespace.min.Xmlns" diagnostics="opl.min" test="exists(netex:Xmlns)"><sch:name/> mist het verplichte element Xmlns</sch:assert>
      <sch:assert id="XSD.codespace.max.Xmlns" diagnostics="opl.max" test="count(netex:Xmlns) &lt;= 1"><sch:name/> bevat element Xmlns vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.codespace.max.XmlnsUrl" diagnostics="opl.max" test="count(netex:XmlnsUrl) &lt;= 1"><sch:name/> bevat element XmlnsUrl vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.codespace.min.Description" diagnostics="opl.min" test="exists(netex:Description)"><sch:name/> mist het verplichte element Description</sch:assert>
      <sch:assert id="XSD.codespace.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.codespace.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Xmlns or self::netex:XmlnsUrl or self::netex:Description] return concat(local-name($c), ' '), ''), '^(?:Xmlns (?:XmlnsUrl )?Description )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Xmlns or self::netex:XmlnsUrl or self::netex:Description] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Colour">
      <sch:assert id="XSD.ColourValueType.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Comment">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:CompositeFrame">
      <sch:assert id="XSD.compositeFrame.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:ValidBetween or self::netex:Description or self::netex:TypeOfFrameRef or self::netex:codespaces or self::netex:FrameDefaults or self::netex:frames)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:ValidBetween or self::netex:Description or self::netex:TypeOfFrameRef or self::netex:codespaces or self::netex:FrameDefaults or self::netex:frames)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.compositeFrame.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.compositeFrame.max.ValidBetween" diagnostics="opl.max" test="count(netex:ValidBetween) &lt;= 1"><sch:name/> bevat element ValidBetween vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.compositeFrame.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.compositeFrame.min.TypeOfFrameRef" diagnostics="opl.min" test="exists(netex:TypeOfFrameRef)"><sch:name/> mist het verplichte element TypeOfFrameRef</sch:assert>
      <sch:assert id="XSD.compositeFrame.max.TypeOfFrameRef" diagnostics="opl.max" test="count(netex:TypeOfFrameRef) &lt;= 1"><sch:name/> bevat element TypeOfFrameRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.compositeFrame.max.codespaces" diagnostics="opl.max" test="count(netex:codespaces) &lt;= 1"><sch:name/> bevat element codespaces vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.compositeFrame.min.FrameDefaults" diagnostics="opl.min" test="exists(netex:FrameDefaults)"><sch:name/> mist het verplichte element FrameDefaults</sch:assert>
      <sch:assert id="XSD.compositeFrame.max.FrameDefaults" diagnostics="opl.max" test="count(netex:FrameDefaults) &lt;= 1"><sch:name/> bevat element FrameDefaults vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.compositeFrame.max.frames" diagnostics="opl.max" test="count(netex:frames) &lt;= 1"><sch:name/> bevat element frames vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.compositeFrame.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:ValidBetween or self::netex:Description or self::netex:TypeOfFrameRef or self::netex:codespaces or self::netex:FrameDefaults or self::netex:frames] return concat(local-name($c), ' '), ''), '^(?:(?:ValidBetween )?(?:Description )?TypeOfFrameRef (?:codespaces )?FrameDefaults (?:frames )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:ValidBetween or self::netex:Description or self::netex:TypeOfFrameRef or self::netex:codespaces or self::netex:FrameDefaults or self::netex:frames] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ContactPerson">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Crowding">
      <sch:assert id="XSD.CrowdingEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:CustomerServiceContactDetails">
      <sch:assert id="XSD.CustomerServiceContactDetails.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Email or self::netex:Phone or self::netex:Url)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Email or self::netex:Phone or self::netex:Url)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.CustomerServiceContactDetails.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.CustomerServiceContactDetails.max.Email" diagnostics="opl.max" test="count(netex:Email) &lt;= 1"><sch:name/> bevat element Email vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.CustomerServiceContactDetails.max.Phone" diagnostics="opl.max" test="count(netex:Phone) &lt;= 1"><sch:name/> bevat element Phone vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.CustomerServiceContactDetails.max.Url" diagnostics="opl.max" test="count(netex:Url) &lt;= 1"><sch:name/> bevat element Url vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.CustomerServiceContactDetails.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Email or self::netex:Phone or self::netex:Url] return concat(local-name($c), ' '), ''), '^(?:(?:Email )?(?:Phone )?(?:Url )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Email or self::netex:Phone or self::netex:Url] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DataSource">
      <sch:assert id="XSD.dataSource.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:Email)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:Email)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.dataSource.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.dataSource.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.dataSource.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.dataSource.min.ShortName" diagnostics="opl.min" test="exists(netex:ShortName)"><sch:name/> mist het verplichte element ShortName</sch:assert>
      <sch:assert id="XSD.dataSource.max.ShortName" diagnostics="opl.max" test="count(netex:ShortName) &lt;= 1"><sch:name/> bevat element ShortName vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.dataSource.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.dataSource.max.Email" diagnostics="opl.max" test="count(netex:Email) &lt;= 1"><sch:name/> bevat element Email vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.dataSource.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:Email] return concat(local-name($c), ' '), ''), '^(?:Name ShortName (?:Description )?(?:Email )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:Email] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Date">
      <sch:assert id="XSD.date.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DayEvent">
      <sch:assert id="XSD.DayEventEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DayOfYear">
      <sch:assert id="XSD.gMonthDay.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DayType">
      <sch:assert id="XSD.dayType.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:ShortName or self::netex:properties)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:ShortName or self::netex:properties)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.dayType.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.dayType.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.dayType.max.ShortName" diagnostics="opl.max" test="count(netex:ShortName) &lt;= 1"><sch:name/> bevat element ShortName vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.dayType.min.properties" diagnostics="opl.min" test="exists(netex:properties)"><sch:name/> mist het verplichte element properties</sch:assert>
      <sch:assert id="XSD.dayType.max.properties" diagnostics="opl.max" test="count(netex:properties) &lt;= 1"><sch:name/> bevat element properties vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.dayType.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:properties] return concat(local-name($c), ' '), ''), '^(?:(?:Name )?(?:ShortName )?properties )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:properties] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DayTypeAssignment">
      <sch:assert id="XSD.dayTypeAssignment.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Date or self::netex:DayTypeRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Date or self::netex:DayTypeRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.dayTypeAssignment.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.dayTypeAssignment.min.Date" diagnostics="opl.min" test="exists(netex:Date)"><sch:name/> mist het verplichte element Date</sch:assert>
      <sch:assert id="XSD.dayTypeAssignment.max.Date" diagnostics="opl.max" test="count(netex:Date) &lt;= 1"><sch:name/> bevat element Date vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.dayTypeAssignment.min.DayTypeRef" diagnostics="opl.min" test="exists(netex:DayTypeRef)"><sch:name/> mist het verplichte element DayTypeRef</sch:assert>
      <sch:assert id="XSD.dayTypeAssignment.max.DayTypeRef" diagnostics="opl.max" test="count(netex:DayTypeRef) &lt;= 1"><sch:name/> bevat element DayTypeRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.dayTypeAssignment.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Date or self::netex:DayTypeRef] return concat(local-name($c), ' '), ''), '^(?:Date DayTypeRef )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Date or self::netex:DayTypeRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DayTypeRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DaysOfWeek">
      <sch:assert id="XSD.DaysOfWeekListOfEnumerations.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DeadRun">
      <sch:assert id="XSD.deadRun.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:validityConditions or self::netex:privateCodes or self::netex:Monitored or self::netex:DepartureTime or self::netex:DepartureDayOffset or self::netex:dayTypes or self::netex:DeadRunJourneyPatternRef or self::netex:TimeDemandTypeRef or self::netex:VehicleTypeRef or self::netex:DeadRunType)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:validityConditions or self::netex:privateCodes or self::netex:Monitored or self::netex:DepartureTime or self::netex:DepartureDayOffset or self::netex:dayTypes or self::netex:DeadRunJourneyPatternRef or self::netex:TimeDemandTypeRef or self::netex:VehicleTypeRef or self::netex:DeadRunType)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.deadRun.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.deadRun.min.validityConditions" diagnostics="opl.min" test="exists(netex:validityConditions)"><sch:name/> mist het verplichte element validityConditions</sch:assert>
      <sch:assert id="XSD.deadRun.max.validityConditions" diagnostics="opl.max" test="count(netex:validityConditions) &lt;= 1"><sch:name/> bevat element validityConditions vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.deadRun.min.privateCodes" diagnostics="opl.min" test="exists(netex:privateCodes)"><sch:name/> mist het verplichte element privateCodes</sch:assert>
      <sch:assert id="XSD.deadRun.max.privateCodes" diagnostics="opl.max" test="count(netex:privateCodes) &lt;= 1"><sch:name/> bevat element privateCodes vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.deadRun.max.Monitored" diagnostics="opl.max" test="count(netex:Monitored) &lt;= 1"><sch:name/> bevat element Monitored vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.deadRun.min.DepartureTime" diagnostics="opl.min" test="exists(netex:DepartureTime)"><sch:name/> mist het verplichte element DepartureTime</sch:assert>
      <sch:assert id="XSD.deadRun.max.DepartureTime" diagnostics="opl.max" test="count(netex:DepartureTime) &lt;= 1"><sch:name/> bevat element DepartureTime vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.deadRun.max.DepartureDayOffset" diagnostics="opl.max" test="count(netex:DepartureDayOffset) &lt;= 1"><sch:name/> bevat element DepartureDayOffset vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.deadRun.max.dayTypes" diagnostics="opl.max" test="count(netex:dayTypes) &lt;= 1"><sch:name/> bevat element dayTypes vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.deadRun.min.DeadRunJourneyPatternRef" diagnostics="opl.min" test="exists(netex:DeadRunJourneyPatternRef)"><sch:name/> mist het verplichte element DeadRunJourneyPatternRef</sch:assert>
      <sch:assert id="XSD.deadRun.max.DeadRunJourneyPatternRef" diagnostics="opl.max" test="count(netex:DeadRunJourneyPatternRef) &lt;= 1"><sch:name/> bevat element DeadRunJourneyPatternRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.deadRun.min.TimeDemandTypeRef" diagnostics="opl.min" test="exists(netex:TimeDemandTypeRef)"><sch:name/> mist het verplichte element TimeDemandTypeRef</sch:assert>
      <sch:assert id="XSD.deadRun.max.TimeDemandTypeRef" diagnostics="opl.max" test="count(netex:TimeDemandTypeRef) &lt;= 1"><sch:name/> bevat element TimeDemandTypeRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.deadRun.max.VehicleTypeRef" diagnostics="opl.max" test="count(netex:VehicleTypeRef) &lt;= 1"><sch:name/> bevat element VehicleTypeRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.deadRun.max.DeadRunType" diagnostics="opl.max" test="count(netex:DeadRunType) &lt;= 1"><sch:name/> bevat element DeadRunType vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.deadRun.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:validityConditions or self::netex:privateCodes or self::netex:Monitored or self::netex:DepartureTime or self::netex:DepartureDayOffset or self::netex:dayTypes or self::netex:DeadRunJourneyPatternRef or self::netex:TimeDemandTypeRef or self::netex:VehicleTypeRef or self::netex:DeadRunType] return concat(local-name($c), ' '), ''), '^(?:validityConditions privateCodes (?:Monitored )?DepartureTime (?:DepartureDayOffset )?(?:dayTypes )?DeadRunJourneyPatternRef TimeDemandTypeRef (?:VehicleTypeRef )?(?:DeadRunType )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:validityConditions or self::netex:privateCodes or self::netex:Monitored or self::netex:DepartureTime or self::netex:DepartureDayOffset or self::netex:dayTypes or self::netex:DeadRunJourneyPatternRef or self::netex:TimeDemandTypeRef or self::netex:VehicleTypeRef or self::netex:DeadRunType] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DeadRunJourneyPattern">
      <sch:assert id="XSD.deadRunJourneyPattern.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:pointsInSequence)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:pointsInSequence)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.deadRunJourneyPattern.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.deadRunJourneyPattern.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.deadRunJourneyPattern.min.pointsInSequence" diagnostics="opl.min" test="exists(netex:pointsInSequence)"><sch:name/> mist het verplichte element pointsInSequence</sch:assert>
      <sch:assert id="XSD.deadRunJourneyPattern.max.pointsInSequence" diagnostics="opl.max" test="count(netex:pointsInSequence) &lt;= 1"><sch:name/> bevat element pointsInSequence vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.deadRunJourneyPattern.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:pointsInSequence] return concat(local-name($c), ' '), ''), '^(?:(?:Name )?pointsInSequence )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:pointsInSequence] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DeadRunJourneyPatternRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DeadRunRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DeadRunType">
      <sch:assert id="XSD.DeadRunTypeEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultCodespaceRef">
      <sch:assert id="XSD.SimpleObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.SimpleObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.SimpleObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultCurrency">
      <sch:assert id="XSD.CurrencyType.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultDataSourceRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultLanguage">
      <sch:assert id="XSD.language.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultLocale">
      <sch:assert id="XSD.LocaleStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:TimeZoneOffset or self::netex:TimeZone or self::netex:SummerTimeZoneOffset or self::netex:DefaultLanguage or self::netex:languages)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:TimeZoneOffset or self::netex:TimeZone or self::netex:SummerTimeZoneOffset or self::netex:DefaultLanguage or self::netex:languages)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.LocaleStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.LocaleStructure.max.TimeZoneOffset" diagnostics="opl.max" test="count(netex:TimeZoneOffset) &lt;= 1"><sch:name/> bevat element TimeZoneOffset vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.LocaleStructure.min.TimeZone" diagnostics="opl.min" test="exists(netex:TimeZone)"><sch:name/> mist het verplichte element TimeZone</sch:assert>
      <sch:assert id="XSD.LocaleStructure.max.TimeZone" diagnostics="opl.max" test="count(netex:TimeZone) &lt;= 1"><sch:name/> bevat element TimeZone vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.LocaleStructure.max.SummerTimeZoneOffset" diagnostics="opl.max" test="count(netex:SummerTimeZoneOffset) &lt;= 1"><sch:name/> bevat element SummerTimeZoneOffset vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.LocaleStructure.min.DefaultLanguage" diagnostics="opl.min" test="exists(netex:DefaultLanguage)"><sch:name/> mist het verplichte element DefaultLanguage</sch:assert>
      <sch:assert id="XSD.LocaleStructure.max.DefaultLanguage" diagnostics="opl.max" test="count(netex:DefaultLanguage) &lt;= 1"><sch:name/> bevat element DefaultLanguage vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.LocaleStructure.max.languages" diagnostics="opl.max" test="count(netex:languages) &lt;= 1"><sch:name/> bevat element languages vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.LocaleStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:TimeZoneOffset or self::netex:TimeZone or self::netex:SummerTimeZoneOffset or self::netex:DefaultLanguage or self::netex:languages] return concat(local-name($c), ' '), ''), '^(?:(?:TimeZoneOffset )?TimeZone (?:SummerTimeZoneOffset )?DefaultLanguage (?:languages )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:TimeZoneOffset or self::netex:TimeZone or self::netex:SummerTimeZoneOffset or self::netex:DefaultLanguage or self::netex:languages] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultLocationSystem">
      <sch:assert id="XSD.normalizedString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultResponsibilitySetRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DefaultSystemOfUnits">
      <sch:assert id="XSD.SystemOfUnits.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DepartureDayOffset">
      <sch:assert id="XSD.integer.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DepartureTime">
      <sch:assert id="XSD.time.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DestinationDisplay">
      <sch:assert id="XSD.destinationDisplay.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:privateCodes or self::netex:Name or self::netex:SideText or self::netex:FrontText or self::netex:Presentation or self::netex:vias or self::netex:variants)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:privateCodes or self::netex:Name or self::netex:SideText or self::netex:FrontText or self::netex:Presentation or self::netex:vias or self::netex:variants)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.destinationDisplay.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.destinationDisplay.max.privateCodes" diagnostics="opl.max" test="count(netex:privateCodes) &lt;= 1"><sch:name/> bevat element privateCodes vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.destinationDisplay.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.destinationDisplay.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.destinationDisplay.max.SideText" diagnostics="opl.max" test="count(netex:SideText) &lt;= 1"><sch:name/> bevat element SideText vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.destinationDisplay.min.FrontText" diagnostics="opl.min" test="exists(netex:FrontText)"><sch:name/> mist het verplichte element FrontText</sch:assert>
      <sch:assert id="XSD.destinationDisplay.max.FrontText" diagnostics="opl.max" test="count(netex:FrontText) &lt;= 1"><sch:name/> bevat element FrontText vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.destinationDisplay.max.Presentation" diagnostics="opl.max" test="count(netex:Presentation) &lt;= 1"><sch:name/> bevat element Presentation vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.destinationDisplay.max.vias" diagnostics="opl.max" test="count(netex:vias) &lt;= 1"><sch:name/> bevat element vias vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.destinationDisplay.max.variants" diagnostics="opl.max" test="count(netex:variants) &lt;= 1"><sch:name/> bevat element variants vaker dan toegestaan (1x)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DestinationDisplayRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DestinationDisplayVariant">
      <sch:assert id="XSD.destinationDisplayVariant.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Extensions or self::netex:DestinationDisplayVariantMediaType or self::netex:Name or self::netex:vias)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Extensions or self::netex:DestinationDisplayVariantMediaType or self::netex:Name or self::netex:vias)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.destinationDisplayVariant.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.destinationDisplayVariant.min.Extensions" diagnostics="opl.min" test="exists(netex:Extensions)"><sch:name/> mist het verplichte element Extensions</sch:assert>
      <sch:assert id="XSD.destinationDisplayVariant.max.Extensions" diagnostics="opl.max" test="count(netex:Extensions) &lt;= 1"><sch:name/> bevat element Extensions vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.destinationDisplayVariant.min.DestinationDisplayVariantMediaType" diagnostics="opl.min" test="exists(netex:DestinationDisplayVariantMediaType)"><sch:name/> mist het verplichte element DestinationDisplayVariantMediaType</sch:assert>
      <sch:assert id="XSD.destinationDisplayVariant.max.DestinationDisplayVariantMediaType" diagnostics="opl.max" test="count(netex:DestinationDisplayVariantMediaType) &lt;= 1"><sch:name/> bevat element DestinationDisplayVariantMediaType vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.destinationDisplayVariant.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.destinationDisplayVariant.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.destinationDisplayVariant.max.vias" diagnostics="opl.max" test="count(netex:vias) &lt;= 1"><sch:name/> bevat element vias vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.destinationDisplayVariant.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Extensions or self::netex:DestinationDisplayVariantMediaType or self::netex:Name or self::netex:vias] return concat(local-name($c), ' '), ''), '^(?:Extensions DestinationDisplayVariantMediaType Name (?:vias )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Extensions or self::netex:DestinationDisplayVariantMediaType or self::netex:Name or self::netex:vias] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DestinationDisplayVariantMediaType">
      <sch:assert id="XSD.DeliveryVariantTypeEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DirectionType">
      <sch:assert id="XSD.DirectionTypeEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Distance">
      <sch:assert id="XSD.decimal.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:DistanceFromStart">
      <sch:assert id="XSD.decimal.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Dynamic">
      <sch:assert id="XSD.DynamicAdvertisementEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Email">
      <sch:assert id="XSD.EmailAddressType.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:EndTime">
      <sch:assert id="XSD.time.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:EndTimeDayOffset">
      <sch:assert id="XSD.integer.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:EscalatorFreeAccess">
      <sch:assert id="XSD.LimitationStatusEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:EuroClass">
      <sch:assert id="XSD.normalizedString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ExternalLineRef">
      <sch:assert id="XSD.ExternalObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.ExternalObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.ExternalObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FareClass">
      <sch:assert id="XSD.FareClassEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FinishingDuration">
      <sch:assert id="XSD.duration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FirstAxleHeight">
      <sch:assert id="XSD.LengthType.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FirstDayOffset">
      <sch:assert id="XSD.integer.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FirstDepartureTime">
      <sch:assert id="XSD.time.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleArea">
      <sch:assert id="XSD.flexibleArea.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:members or self::gml:Polygon or self::netex:BoardingUse or self::netex:AlightingUse)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:members or self::gml:Polygon or self::netex:BoardingUse or self::netex:AlightingUse)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.flexibleArea.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.flexibleArea.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexibleArea.min.ShortName" diagnostics="opl.min" test="exists(netex:ShortName)"><sch:name/> mist het verplichte element ShortName</sch:assert>
      <sch:assert id="XSD.flexibleArea.max.ShortName" diagnostics="opl.max" test="count(netex:ShortName) &lt;= 1"><sch:name/> bevat element ShortName vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexibleArea.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexibleArea.max.members" diagnostics="opl.max" test="count(netex:members) &lt;= 1"><sch:name/> bevat element members vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexibleArea.max.Polygon" diagnostics="opl.max" test="count(gml:Polygon) &lt;= 1"><sch:name/> bevat element Polygon vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexibleArea.min.BoardingUse" diagnostics="opl.min" test="exists(netex:BoardingUse)"><sch:name/> mist het verplichte element BoardingUse</sch:assert>
      <sch:assert id="XSD.flexibleArea.max.BoardingUse" diagnostics="opl.max" test="count(netex:BoardingUse) &lt;= 1"><sch:name/> bevat element BoardingUse vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexibleArea.min.AlightingUse" diagnostics="opl.min" test="exists(netex:AlightingUse)"><sch:name/> mist het verplichte element AlightingUse</sch:assert>
      <sch:assert id="XSD.flexibleArea.max.AlightingUse" diagnostics="opl.max" test="count(netex:AlightingUse) &lt;= 1"><sch:name/> bevat element AlightingUse vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexibleArea.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:members or self::gml:Polygon or self::netex:BoardingUse or self::netex:AlightingUse] return concat(local-name($c), ' '), ''), '^(?:(?:Name )?ShortName (?:Description )?(?:members )?(?:Polygon )?BoardingUse AlightingUse )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:members or self::gml:Polygon or self::netex:BoardingUse or self::netex:AlightingUse] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleLineType">
      <sch:assert id="XSD.FlexibleLineTypeEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexiblePointProperties">
      <sch:assert id="XSD.flexiblePointProperties.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:MayBeSkipped or self::netex:PointStandingForAZone or self::netex:ZoneContainingStops)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:MayBeSkipped or self::netex:PointStandingForAZone or self::netex:ZoneContainingStops)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.flexiblePointProperties.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.flexiblePointProperties.max.MayBeSkipped" diagnostics="opl.max" test="count(netex:MayBeSkipped) &lt;= 1"><sch:name/> bevat element MayBeSkipped vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexiblePointProperties.max.PointStandingForAZone" diagnostics="opl.max" test="count(netex:PointStandingForAZone) &lt;= 1"><sch:name/> bevat element PointStandingForAZone vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexiblePointProperties.max.ZoneContainingStops" diagnostics="opl.max" test="count(netex:ZoneContainingStops) &lt;= 1"><sch:name/> bevat element ZoneContainingStops vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexiblePointProperties.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:MayBeSkipped or self::netex:PointStandingForAZone or self::netex:ZoneContainingStops] return concat(local-name($c), ' '), ''), '^(?:(?:MayBeSkipped )?(?:PointStandingForAZone )?(?:ZoneContainingStops )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:MayBeSkipped or self::netex:PointStandingForAZone or self::netex:ZoneContainingStops] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleRoute">
      <sch:assert id="XSD.flexibleRoute.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.flexibleRoute.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexibleRoute.max.LineRef" diagnostics="opl.max" test="count(netex:LineRef) &lt;= 1"><sch:name/> bevat element LineRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexibleRoute.min.DirectionType" diagnostics="opl.min" test="exists(netex:DirectionType)"><sch:name/> mist het verplichte element DirectionType</sch:assert>
      <sch:assert id="XSD.flexibleRoute.max.DirectionType" diagnostics="opl.max" test="count(netex:DirectionType) &lt;= 1"><sch:name/> bevat element DirectionType vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexibleRoute.min.pointsInSequence" diagnostics="opl.min" test="exists(netex:pointsInSequence)"><sch:name/> mist het verplichte element pointsInSequence</sch:assert>
      <sch:assert id="XSD.flexibleRoute.max.pointsInSequence" diagnostics="opl.max" test="count(netex:pointsInSequence) &lt;= 1"><sch:name/> bevat element pointsInSequence vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexibleRoute.min.FlexibleRouteType" diagnostics="opl.min" test="exists(netex:FlexibleRouteType)"><sch:name/> mist het verplichte element FlexibleRouteType</sch:assert>
      <sch:assert id="XSD.flexibleRoute.max.FlexibleRouteType" diagnostics="opl.max" test="count(netex:FlexibleRouteType) &lt;= 1"><sch:name/> bevat element FlexibleRouteType vaker dan toegestaan (1x)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleRouteType">
      <sch:assert id="XSD.FlexibleRouteTypeEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleServiceProperties">
      <sch:assert id="XSD.flexibleServiceProperties.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.flexibleServiceProperties.max.FlexibleServiceType" diagnostics="opl.max" test="count(netex:FlexibleServiceType) &lt;= 1"><sch:name/> bevat element FlexibleServiceType vaker dan toegestaan (1x)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleServiceType">
      <sch:assert id="XSD.FlexibleServiceTypeEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleStopAssignment">
      <sch:assert id="XSD.flexibleStopAssignment.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:ScheduledStopPointRef or self::netex:FlexibleStopPlaceRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:ScheduledStopPointRef or self::netex:FlexibleStopPlaceRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.flexibleStopAssignment.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.flexibleStopAssignment.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexibleStopAssignment.min.ScheduledStopPointRef" diagnostics="opl.min" test="exists(netex:ScheduledStopPointRef)"><sch:name/> mist het verplichte element ScheduledStopPointRef</sch:assert>
      <sch:assert id="XSD.flexibleStopAssignment.max.ScheduledStopPointRef" diagnostics="opl.max" test="count(netex:ScheduledStopPointRef) &lt;= 1"><sch:name/> bevat element ScheduledStopPointRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexibleStopAssignment.min.FlexibleStopPlaceRef" diagnostics="opl.min" test="exists(netex:FlexibleStopPlaceRef)"><sch:name/> mist het verplichte element FlexibleStopPlaceRef</sch:assert>
      <sch:assert id="XSD.flexibleStopAssignment.max.FlexibleStopPlaceRef" diagnostics="opl.max" test="count(netex:FlexibleStopPlaceRef) &lt;= 1"><sch:name/> bevat element FlexibleStopPlaceRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexibleStopAssignment.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:ScheduledStopPointRef or self::netex:FlexibleStopPlaceRef] return concat(local-name($c), ' '), ''), '^(?:(?:Name )?ScheduledStopPointRef FlexibleStopPlaceRef )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:ScheduledStopPointRef or self::netex:FlexibleStopPlaceRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleStopPlace">
      <sch:assert id="XSD.flexibleStopPlace.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:TransportMode or self::netex:PublicCode or self::netex:areas)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:TransportMode or self::netex:PublicCode or self::netex:areas)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.flexibleStopPlace.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.flexibleStopPlace.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexibleStopPlace.min.ShortName" diagnostics="opl.min" test="exists(netex:ShortName)"><sch:name/> mist het verplichte element ShortName</sch:assert>
      <sch:assert id="XSD.flexibleStopPlace.max.ShortName" diagnostics="opl.max" test="count(netex:ShortName) &lt;= 1"><sch:name/> bevat element ShortName vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexibleStopPlace.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexibleStopPlace.min.TransportMode" diagnostics="opl.min" test="exists(netex:TransportMode)"><sch:name/> mist het verplichte element TransportMode</sch:assert>
      <sch:assert id="XSD.flexibleStopPlace.max.TransportMode" diagnostics="opl.max" test="count(netex:TransportMode) &lt;= 1"><sch:name/> bevat element TransportMode vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexibleStopPlace.max.PublicCode" diagnostics="opl.max" test="count(netex:PublicCode) &lt;= 1"><sch:name/> bevat element PublicCode vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexibleStopPlace.max.areas" diagnostics="opl.max" test="count(netex:areas) &lt;= 1"><sch:name/> bevat element areas vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.flexibleStopPlace.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:TransportMode or self::netex:PublicCode or self::netex:areas] return concat(local-name($c), ' '), ''), '^(?:(?:Name )?ShortName (?:Description )?TransportMode (?:PublicCode )?(?:areas )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:TransportMode or self::netex:PublicCode or self::netex:areas] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FlexibleStopPlaceRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ForAlighting">
      <sch:assert id="XSD.boolean.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ForBoarding">
      <sch:assert id="XSD.boolean.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FromDate">
      <sch:assert id="XSD.dateTime.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FromJourneyRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FrontText">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FuelType">
      <sch:assert id="XSD.FuelTypeEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:FurtherDetails">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:GapToPlatform">
      <sch:assert id="XSD.LengthType.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:GeneralFrame">
      <sch:assert id="XSD.generalFrame.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Description or self::netex:TypeOfFrameRef or self::netex:members)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Description or self::netex:TypeOfFrameRef or self::netex:members)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.generalFrame.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.generalFrame.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.generalFrame.min.TypeOfFrameRef" diagnostics="opl.min" test="exists(netex:TypeOfFrameRef)"><sch:name/> mist het verplichte element TypeOfFrameRef</sch:assert>
      <sch:assert id="XSD.generalFrame.max.TypeOfFrameRef" diagnostics="opl.max" test="count(netex:TypeOfFrameRef) &lt;= 1"><sch:name/> bevat element TypeOfFrameRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.generalFrame.min.members" diagnostics="opl.min" test="exists(netex:members)"><sch:name/> mist het verplichte element members</sch:assert>
      <sch:assert id="XSD.generalFrame.max.members" diagnostics="opl.max" test="count(netex:members) &lt;= 1"><sch:name/> bevat element members vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.generalFrame.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Description or self::netex:TypeOfFrameRef or self::netex:members] return concat(local-name($c), ' '), ''), '^(?:(?:Description )?TypeOfFrameRef members )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Description or self::netex:TypeOfFrameRef or self::netex:members] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:GroupOfLines">
      <sch:assert id="XSD.groupOfLines.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:members or self::netex:TransportMode or self::netex:GroupOfLinesType)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:members or self::netex:TransportMode or self::netex:GroupOfLinesType)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.groupOfLines.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.groupOfLines.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.groupOfLines.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.groupOfLines.min.ShortName" diagnostics="opl.min" test="exists(netex:ShortName)"><sch:name/> mist het verplichte element ShortName</sch:assert>
      <sch:assert id="XSD.groupOfLines.max.ShortName" diagnostics="opl.max" test="count(netex:ShortName) &lt;= 1"><sch:name/> bevat element ShortName vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.groupOfLines.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.groupOfLines.min.members" diagnostics="opl.min" test="exists(netex:members)"><sch:name/> mist het verplichte element members</sch:assert>
      <sch:assert id="XSD.groupOfLines.max.members" diagnostics="opl.max" test="count(netex:members) &lt;= 1"><sch:name/> bevat element members vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.groupOfLines.max.TransportMode" diagnostics="opl.max" test="count(netex:TransportMode) &lt;= 1"><sch:name/> bevat element TransportMode vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.groupOfLines.min.GroupOfLinesType" diagnostics="opl.min" test="exists(netex:GroupOfLinesType)"><sch:name/> mist het verplichte element GroupOfLinesType</sch:assert>
      <sch:assert id="XSD.groupOfLines.max.GroupOfLinesType" diagnostics="opl.max" test="count(netex:GroupOfLinesType) &lt;= 1"><sch:name/> bevat element GroupOfLinesType vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.groupOfLines.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:members or self::netex:TransportMode or self::netex:GroupOfLinesType] return concat(local-name($c), ' '), ''), '^(?:Name ShortName (?:Description )?members (?:TransportMode )?GroupOfLinesType )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:members or self::netex:TransportMode or self::netex:GroupOfLinesType] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Guaranteed">
      <sch:assert id="XSD.boolean.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:HailAndRideArea">
      <sch:assert id="XSD.hailAndRideArea.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:BoardingUse or self::netex:AlightingUse or self::netex:StartPointRef or self::netex:EndPointRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:BoardingUse or self::netex:AlightingUse or self::netex:StartPointRef or self::netex:EndPointRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.hailAndRideArea.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.hailAndRideArea.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.hailAndRideArea.min.ShortName" diagnostics="opl.min" test="exists(netex:ShortName)"><sch:name/> mist het verplichte element ShortName</sch:assert>
      <sch:assert id="XSD.hailAndRideArea.max.ShortName" diagnostics="opl.max" test="count(netex:ShortName) &lt;= 1"><sch:name/> bevat element ShortName vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.hailAndRideArea.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.hailAndRideArea.min.BoardingUse" diagnostics="opl.min" test="exists(netex:BoardingUse)"><sch:name/> mist het verplichte element BoardingUse</sch:assert>
      <sch:assert id="XSD.hailAndRideArea.max.BoardingUse" diagnostics="opl.max" test="count(netex:BoardingUse) &lt;= 1"><sch:name/> bevat element BoardingUse vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.hailAndRideArea.min.AlightingUse" diagnostics="opl.min" test="exists(netex:AlightingUse)"><sch:name/> mist het verplichte element AlightingUse</sch:assert>
      <sch:assert id="XSD.hailAndRideArea.max.AlightingUse" diagnostics="opl.max" test="count(netex:AlightingUse) &lt;= 1"><sch:name/> bevat element AlightingUse vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.hailAndRideArea.min.StartPointRef" diagnostics="opl.min" test="exists(netex:StartPointRef)"><sch:name/> mist het verplichte element StartPointRef</sch:assert>
      <sch:assert id="XSD.hailAndRideArea.max.StartPointRef" diagnostics="opl.max" test="count(netex:StartPointRef) &lt;= 1"><sch:name/> bevat element StartPointRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.hailAndRideArea.min.EndPointRef" diagnostics="opl.min" test="exists(netex:EndPointRef)"><sch:name/> mist het verplichte element EndPointRef</sch:assert>
      <sch:assert id="XSD.hailAndRideArea.max.EndPointRef" diagnostics="opl.max" test="count(netex:EndPointRef) &lt;= 1"><sch:name/> bevat element EndPointRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.hailAndRideArea.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:BoardingUse or self::netex:AlightingUse or self::netex:StartPointRef or self::netex:EndPointRef] return concat(local-name($c), ' '), ''), '^(?:(?:Name )?ShortName (?:Description )?BoardingUse AlightingUse StartPointRef EndPointRef )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:BoardingUse or self::netex:AlightingUse or self::netex:StartPointRef or self::netex:EndPointRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:HasHoist">
      <sch:assert id="XSD.boolean.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:HasLiftOrRamp">
      <sch:assert id="XSD.boolean.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:HeadwayJourneyGroup">
      <sch:assert id="XSD.headwayJourneyGroup.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Description or self::netex:FirstDepartureTime or self::netex:FirstDayOffset or self::netex:LastDepartureTime or self::netex:LastDayOffset or self::netex:ScheduledHeadwayInterval or self::netex:MinimumHeadwayInterval or self::netex:MaximumHeadwayInterval)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Description or self::netex:FirstDepartureTime or self::netex:FirstDayOffset or self::netex:LastDepartureTime or self::netex:LastDayOffset or self::netex:ScheduledHeadwayInterval or self::netex:MinimumHeadwayInterval or self::netex:MaximumHeadwayInterval)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.headwayJourneyGroup.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.headwayJourneyGroup.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.headwayJourneyGroup.min.FirstDepartureTime" diagnostics="opl.min" test="exists(netex:FirstDepartureTime)"><sch:name/> mist het verplichte element FirstDepartureTime</sch:assert>
      <sch:assert id="XSD.headwayJourneyGroup.max.FirstDepartureTime" diagnostics="opl.max" test="count(netex:FirstDepartureTime) &lt;= 1"><sch:name/> bevat element FirstDepartureTime vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.headwayJourneyGroup.max.FirstDayOffset" diagnostics="opl.max" test="count(netex:FirstDayOffset) &lt;= 1"><sch:name/> bevat element FirstDayOffset vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.headwayJourneyGroup.min.LastDepartureTime" diagnostics="opl.min" test="exists(netex:LastDepartureTime)"><sch:name/> mist het verplichte element LastDepartureTime</sch:assert>
      <sch:assert id="XSD.headwayJourneyGroup.max.LastDepartureTime" diagnostics="opl.max" test="count(netex:LastDepartureTime) &lt;= 1"><sch:name/> bevat element LastDepartureTime vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.headwayJourneyGroup.max.LastDayOffset" diagnostics="opl.max" test="count(netex:LastDayOffset) &lt;= 1"><sch:name/> bevat element LastDayOffset vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.headwayJourneyGroup.max.ScheduledHeadwayInterval" diagnostics="opl.max" test="count(netex:ScheduledHeadwayInterval) &lt;= 1"><sch:name/> bevat element ScheduledHeadwayInterval vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.headwayJourneyGroup.max.MinimumHeadwayInterval" diagnostics="opl.max" test="count(netex:MinimumHeadwayInterval) &lt;= 1"><sch:name/> bevat element MinimumHeadwayInterval vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.headwayJourneyGroup.max.MaximumHeadwayInterval" diagnostics="opl.max" test="count(netex:MaximumHeadwayInterval) &lt;= 1"><sch:name/> bevat element MaximumHeadwayInterval vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.headwayJourneyGroup.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Description or self::netex:FirstDepartureTime or self::netex:FirstDayOffset or self::netex:LastDepartureTime or self::netex:LastDayOffset or self::netex:ScheduledHeadwayInterval or self::netex:MinimumHeadwayInterval or self::netex:MaximumHeadwayInterval] return concat(local-name($c), ' '), ''), '^(?:(?:Description )?FirstDepartureTime (?:FirstDayOffset )?LastDepartureTime (?:LastDayOffset )?(?:ScheduledHeadwayInterval )?(?:MinimumHeadwayInterval )?(?:MaximumHeadwayInterval )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Description or self::netex:FirstDepartureTime or self::netex:FirstDayOffset or self::netex:LastDepartureTime or self::netex:LastDayOffset or self::netex:ScheduledHeadwayInterval or self::netex:MinimumHeadwayInterval or self::netex:MaximumHeadwayInterval] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Height">
      <sch:assert id="XSD.LengthType.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:HolidayTypes">
      <sch:assert id="XSD.HolidayTypesListOfEnumerations.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Image">
      <sch:assert id="XSD.imageURI.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:InfoLink">
      <sch:assert id="XSD.iconURI.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:InfrastructureFrame">
      <sch:assert id="XSD.infrastructureFrame.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:TypeOfFrameRef or self::netex:activationPoints)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:TypeOfFrameRef or self::netex:activationPoints)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.infrastructureFrame.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.infrastructureFrame.min.TypeOfFrameRef" diagnostics="opl.min" test="exists(netex:TypeOfFrameRef)"><sch:name/> mist het verplichte element TypeOfFrameRef</sch:assert>
      <sch:assert id="XSD.infrastructureFrame.max.TypeOfFrameRef" diagnostics="opl.max" test="count(netex:TypeOfFrameRef) &lt;= 1"><sch:name/> bevat element TypeOfFrameRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.infrastructureFrame.max.activationPoints" diagnostics="opl.max" test="count(netex:activationPoints) &lt;= 1"><sch:name/> bevat element activationPoints vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.infrastructureFrame.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:TypeOfFrameRef or self::netex:activationPoints] return concat(local-name($c), ' '), ''), '^(?:TypeOfFrameRef (?:activationPoints )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:TypeOfFrameRef or self::netex:activationPoints] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:IsAvailable">
      <sch:assert id="XSD.boolean.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:IsWaitPoint">
      <sch:assert id="XSD.boolean.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:JourneyLayover">
      <sch:assert id="XSD.journeyLayover.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Layover or self::netex:ScheduledStopPointRef or self::netex:TimingPointRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Layover or self::netex:ScheduledStopPointRef or self::netex:TimingPointRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.journeyLayover.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.journeyLayover.min.Layover" diagnostics="opl.min" test="exists(netex:Layover)"><sch:name/> mist het verplichte element Layover</sch:assert>
      <sch:assert id="XSD.journeyLayover.max.Layover" diagnostics="opl.max" test="count(netex:Layover) &lt;= 1"><sch:name/> bevat element Layover vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.journeyLayover.max.ScheduledStopPointRef" diagnostics="opl.max" test="count(netex:ScheduledStopPointRef) &lt;= 1"><sch:name/> bevat element ScheduledStopPointRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.journeyLayover.max.TimingPointRef" diagnostics="opl.max" test="count(netex:TimingPointRef) &lt;= 1"><sch:name/> bevat element TimingPointRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.journeyLayover.keuze.min" diagnostics="opl.keuze.min" test="exists(netex:ScheduledStopPointRef | netex:TimingPointRef)"><sch:name/> moet een van de volgende elementen bevatten: ScheduledStopPointRef | TimingPointRef</sch:assert>
      <sch:assert id="XSD.journeyLayover.keuze.max" diagnostics="opl.keuze.max" test="((if (netex:ScheduledStopPointRef) then 1 else 0) + (if (netex:TimingPointRef) then 1 else 0)) &lt;= 1"><sch:name/> mag maar een van de volgende alternatieven bevatten: ScheduledStopPointRef | TimingPointRef</sch:assert>
      <sch:assert id="XSD.journeyLayover.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Layover or self::netex:ScheduledStopPointRef or self::netex:TimingPointRef] return concat(local-name($c), ' '), ''), '^(?:Layover (?:ScheduledStopPointRef |TimingPointRef ))$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Layover or self::netex:ScheduledStopPointRef or self::netex:TimingPointRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:JourneyRunTime">
      <sch:assert id="XSD.journeyRunTime.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:TimingLinkRef or self::netex:RunTime)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:TimingLinkRef or self::netex:RunTime)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.journeyRunTime.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.journeyRunTime.min.TimingLinkRef" diagnostics="opl.min" test="exists(netex:TimingLinkRef)"><sch:name/> mist het verplichte element TimingLinkRef</sch:assert>
      <sch:assert id="XSD.journeyRunTime.max.TimingLinkRef" diagnostics="opl.max" test="count(netex:TimingLinkRef) &lt;= 1"><sch:name/> bevat element TimingLinkRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.journeyRunTime.min.RunTime" diagnostics="opl.min" test="exists(netex:RunTime)"><sch:name/> mist het verplichte element RunTime</sch:assert>
      <sch:assert id="XSD.journeyRunTime.max.RunTime" diagnostics="opl.max" test="count(netex:RunTime) &lt;= 1"><sch:name/> bevat element RunTime vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.journeyRunTime.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:TimingLinkRef or self::netex:RunTime] return concat(local-name($c), ' '), ''), '^(?:TimingLinkRef RunTime )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:TimingLinkRef or self::netex:RunTime] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:JourneyWaitTime">
      <sch:assert id="XSD.journeyWaitTime.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:ScheduledStopPointRef or self::netex:TimingPointRef or self::netex:WaitTime)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:ScheduledStopPointRef or self::netex:TimingPointRef or self::netex:WaitTime)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.journeyWaitTime.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.journeyWaitTime.max.ScheduledStopPointRef" diagnostics="opl.max" test="count(netex:ScheduledStopPointRef) &lt;= 1"><sch:name/> bevat element ScheduledStopPointRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.journeyWaitTime.max.TimingPointRef" diagnostics="opl.max" test="count(netex:TimingPointRef) &lt;= 1"><sch:name/> bevat element TimingPointRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.journeyWaitTime.min.WaitTime" diagnostics="opl.min" test="exists(netex:WaitTime)"><sch:name/> mist het verplichte element WaitTime</sch:assert>
      <sch:assert id="XSD.journeyWaitTime.max.WaitTime" diagnostics="opl.max" test="count(netex:WaitTime) &lt;= 1"><sch:name/> bevat element WaitTime vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.journeyWaitTime.keuze.min" diagnostics="opl.keuze.min" test="exists(netex:ScheduledStopPointRef | netex:TimingPointRef)"><sch:name/> moet een van de volgende elementen bevatten: ScheduledStopPointRef | TimingPointRef</sch:assert>
      <sch:assert id="XSD.journeyWaitTime.keuze.max" diagnostics="opl.keuze.max" test="((if (netex:ScheduledStopPointRef) then 1 else 0) + (if (netex:TimingPointRef) then 1 else 0)) &lt;= 1"><sch:name/> mag maar een van de volgende alternatieven bevatten: ScheduledStopPointRef | TimingPointRef</sch:assert>
      <sch:assert id="XSD.journeyWaitTime.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:ScheduledStopPointRef or self::netex:TimingPointRef or self::netex:WaitTime] return concat(local-name($c), ' '), ''), '^(?:(?:ScheduledStopPointRef |TimingPointRef )WaitTime )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:ScheduledStopPointRef or self::netex:TimingPointRef or self::netex:WaitTime] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Key">
      <sch:assert id="XSD.normalizedString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:KeyValue">
      <sch:assert id="XSD.KeyValue.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Key or self::netex:Value)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Key or self::netex:Value)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.KeyValue.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.KeyValue.min.Key" diagnostics="opl.min" test="exists(netex:Key)"><sch:name/> mist het verplichte element Key</sch:assert>
      <sch:assert id="XSD.KeyValue.max.Key" diagnostics="opl.max" test="count(netex:Key) &lt;= 1"><sch:name/> bevat element Key vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.KeyValue.min.Value" diagnostics="opl.min" test="exists(netex:Value)"><sch:name/> mist het verplichte element Value</sch:assert>
      <sch:assert id="XSD.KeyValue.max.Value" diagnostics="opl.max" test="count(netex:Value) &lt;= 1"><sch:name/> bevat element Value vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.KeyValue.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Key or self::netex:Value] return concat(local-name($c), ' '), ''), '^(?:Key Value )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Key or self::netex:Value] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Language">
      <sch:assert id="XSD.language.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:LanguageUsage">
      <sch:assert id="XSD.languageUsage.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Language or self::netex:LanguageUse)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Language or self::netex:LanguageUse)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.languageUsage.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.languageUsage.min.Language" diagnostics="opl.min" test="exists(netex:Language)"><sch:name/> mist het verplichte element Language</sch:assert>
      <sch:assert id="XSD.languageUsage.max.Language" diagnostics="opl.max" test="count(netex:Language) &lt;= 1"><sch:name/> bevat element Language vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.languageUsage.min.LanguageUse" diagnostics="opl.min" test="exists(netex:LanguageUse)"><sch:name/> mist het verplichte element LanguageUse</sch:assert>
      <sch:assert id="XSD.languageUsage.max.LanguageUse" diagnostics="opl.max" test="count(netex:LanguageUse) &lt;= 1"><sch:name/> bevat element LanguageUse vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.languageUsage.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Language or self::netex:LanguageUse] return concat(local-name($c), ' '), ''), '^(?:Language LanguageUse )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Language or self::netex:LanguageUse] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:LanguageUse">
      <sch:assert id="XSD.NMTOKEN.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:LastDayOffset">
      <sch:assert id="XSD.integer.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:LastDepartureTime">
      <sch:assert id="XSD.time.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:LatestBookingTime">
      <sch:assert id="XSD.time.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Layover">
      <sch:assert id="XSD.duration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Length">
      <sch:assert id="XSD.LengthType.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:LiftFreeAccess">
      <sch:assert id="XSD.LimitationStatusEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Line">
      <sch:assert id="XSD.line.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.line.max.privateCodes" diagnostics="opl.max" test="count(netex:privateCodes) &lt;= 1"><sch:name/> bevat element privateCodes vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.line.max.BrandingRef" diagnostics="opl.max" test="count(netex:BrandingRef) &lt;= 1"><sch:name/> bevat element BrandingRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.line.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.line.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.line.max.ShortName" diagnostics="opl.max" test="count(netex:ShortName) &lt;= 1"><sch:name/> bevat element ShortName vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.line.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.line.min.TransportMode" diagnostics="opl.min" test="exists(netex:TransportMode)"><sch:name/> mist het verplichte element TransportMode</sch:assert>
      <sch:assert id="XSD.line.max.TransportMode" diagnostics="opl.max" test="count(netex:TransportMode) &lt;= 1"><sch:name/> bevat element TransportMode vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.line.max.TransportSubmode" diagnostics="opl.max" test="count(netex:TransportSubmode) &lt;= 1"><sch:name/> bevat element TransportSubmode vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.line.max.Url" diagnostics="opl.max" test="count(netex:Url) &lt;= 1"><sch:name/> bevat element Url vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.line.max.PublicCode" diagnostics="opl.max" test="count(netex:PublicCode) &lt;= 1"><sch:name/> bevat element PublicCode vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.line.max.ExternalLineRef" diagnostics="opl.max" test="count(netex:ExternalLineRef) &lt;= 1"><sch:name/> bevat element ExternalLineRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.line.max.AuthorityRef" diagnostics="opl.max" test="count(netex:AuthorityRef) &lt;= 1"><sch:name/> bevat element AuthorityRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.line.min.OperatorRef" diagnostics="opl.min" test="exists(netex:OperatorRef)"><sch:name/> mist het verplichte element OperatorRef</sch:assert>
      <sch:assert id="XSD.line.max.OperatorRef" diagnostics="opl.max" test="count(netex:OperatorRef) &lt;= 1"><sch:name/> bevat element OperatorRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.line.max.TypeOfProductCategoryRef" diagnostics="opl.max" test="count(netex:TypeOfProductCategoryRef) &lt;= 1"><sch:name/> bevat element TypeOfProductCategoryRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.line.min.TypeOfServiceRef" diagnostics="opl.min" test="exists(netex:TypeOfServiceRef)"><sch:name/> mist het verplichte element TypeOfServiceRef</sch:assert>
      <sch:assert id="XSD.line.max.TypeOfServiceRef" diagnostics="opl.max" test="count(netex:TypeOfServiceRef) &lt;= 1"><sch:name/> bevat element TypeOfServiceRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.line.min.Monitored" diagnostics="opl.min" test="exists(netex:Monitored)"><sch:name/> mist het verplichte element Monitored</sch:assert>
      <sch:assert id="XSD.line.max.Monitored" diagnostics="opl.max" test="count(netex:Monitored) &lt;= 1"><sch:name/> bevat element Monitored vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.line.max.Presentation" diagnostics="opl.max" test="count(netex:Presentation) &lt;= 1"><sch:name/> bevat element Presentation vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.line.min.AccessibilityAssessment" diagnostics="opl.min" test="exists(netex:AccessibilityAssessment)"><sch:name/> mist het verplichte element AccessibilityAssessment</sch:assert>
      <sch:assert id="XSD.line.max.AccessibilityAssessment" diagnostics="opl.max" test="count(netex:AccessibilityAssessment) &lt;= 1"><sch:name/> bevat element AccessibilityAssessment vaker dan toegestaan (1x)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:LineRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Location">
      <sch:assert id="XSD.LocationStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::gml:pos)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::gml:pos)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.LocationStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.LocationStructure.min.pos" diagnostics="opl.min" test="exists(gml:pos)"><sch:name/> mist het verplichte element pos</sch:assert>
      <sch:assert id="XSD.LocationStructure.max.pos" diagnostics="opl.max" test="count(gml:pos) &lt;= 1"><sch:name/> bevat element pos vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.LocationStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::gml:pos] return concat(local-name($c), ' '), ''), '^(?:pos )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::gml:pos] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:LowFloor">
      <sch:assert id="XSD.boolean.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MaxLength">
      <sch:assert id="XSD.NMTOKEN.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MaximumHeadwayInterval">
      <sch:assert id="XSD.duration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MaximumRange">
      <sch:assert id="XSD.DistanceType.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MaximumVelocity">
      <sch:assert id="XSD.SpeedType.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MayBeSkipped">
      <sch:assert id="XSD.boolean.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MetroSubmode">
      <sch:assert id="XSD.MetroSubmodeEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MinimumBookingPeriod">
      <sch:assert id="XSD.duration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MinimumHeadwayInterval">
      <sch:assert id="XSD.duration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MobilityFacilityList">
      <sch:assert id="XSD.MobilityFacilityList.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:MobilityImpairedAccess">
      <sch:assert id="XSD.LimitationStatusEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Name">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Network">
      <sch:assert id="XSD.network.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:TransportMode or self::netex:GroupOfLinesType or self::netex:AuthorityRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:TransportMode or self::netex:GroupOfLinesType or self::netex:AuthorityRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.network.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.network.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.network.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.network.min.ShortName" diagnostics="opl.min" test="exists(netex:ShortName)"><sch:name/> mist het verplichte element ShortName</sch:assert>
      <sch:assert id="XSD.network.max.ShortName" diagnostics="opl.max" test="count(netex:ShortName) &lt;= 1"><sch:name/> bevat element ShortName vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.network.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.network.max.TransportMode" diagnostics="opl.max" test="count(netex:TransportMode) &lt;= 1"><sch:name/> bevat element TransportMode vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.network.min.GroupOfLinesType" diagnostics="opl.min" test="exists(netex:GroupOfLinesType)"><sch:name/> mist het verplichte element GroupOfLinesType</sch:assert>
      <sch:assert id="XSD.network.max.GroupOfLinesType" diagnostics="opl.max" test="count(netex:GroupOfLinesType) &lt;= 1"><sch:name/> bevat element GroupOfLinesType vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.network.min.AuthorityRef" diagnostics="opl.min" test="exists(netex:AuthorityRef)"><sch:name/> mist het verplichte element AuthorityRef</sch:assert>
      <sch:assert id="XSD.network.max.AuthorityRef" diagnostics="opl.max" test="count(netex:AuthorityRef) &lt;= 1"><sch:name/> bevat element AuthorityRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.network.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:TransportMode or self::netex:GroupOfLinesType or self::netex:AuthorityRef] return concat(local-name($c), ' '), ''), '^(?:Name ShortName (?:Description )?(?:TransportMode )?GroupOfLinesType AuthorityRef )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:TransportMode or self::netex:GroupOfLinesType or self::netex:AuthorityRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Notice">
      <sch:assert id="XSD.notice.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:Text)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:Text)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.notice.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.notice.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.notice.min.Text" diagnostics="opl.min" test="exists(netex:Text)"><sch:name/> mist het verplichte element Text</sch:assert>
      <sch:assert id="XSD.notice.max.Text" diagnostics="opl.max" test="count(netex:Text) &lt;= 1"><sch:name/> bevat element Text vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.notice.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:Text] return concat(local-name($c), ' '), ''), '^(?:(?:Name )?Text )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:Text] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:NoticeAssignment">
      <sch:assert id="XSD.noticeAssignment.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:NoticeRef or self::netex:NoticedObjectRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:NoticeRef or self::netex:NoticedObjectRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.noticeAssignment.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.noticeAssignment.min.NoticeRef" diagnostics="opl.min" test="exists(netex:NoticeRef)"><sch:name/> mist het verplichte element NoticeRef</sch:assert>
      <sch:assert id="XSD.noticeAssignment.max.NoticeRef" diagnostics="opl.max" test="count(netex:NoticeRef) &lt;= 1"><sch:name/> bevat element NoticeRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.noticeAssignment.min.NoticedObjectRef" diagnostics="opl.min" test="exists(netex:NoticedObjectRef)"><sch:name/> mist het verplichte element NoticedObjectRef</sch:assert>
      <sch:assert id="XSD.noticeAssignment.max.NoticedObjectRef" diagnostics="opl.max" test="count(netex:NoticedObjectRef) &lt;= 1"><sch:name/> bevat element NoticedObjectRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.noticeAssignment.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:NoticeRef or self::netex:NoticedObjectRef] return concat(local-name($c), ' '), ''), '^(?:NoticeRef NoticedObjectRef )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:NoticeRef or self::netex:NoticedObjectRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:NoticeRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:NoticedObjectRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:OnwardRouteLinkRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:OnwardTimingLinkRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:OperationalContext">
      <sch:assert id="XSD.operationalContext.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:VehicleMode or self::netex:TransportSubmode)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:VehicleMode or self::netex:TransportSubmode)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.operationalContext.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.operationalContext.min.VehicleMode" diagnostics="opl.min" test="exists(netex:VehicleMode)"><sch:name/> mist het verplichte element VehicleMode</sch:assert>
      <sch:assert id="XSD.operationalContext.max.VehicleMode" diagnostics="opl.max" test="count(netex:VehicleMode) &lt;= 1"><sch:name/> bevat element VehicleMode vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.operationalContext.max.TransportSubmode" diagnostics="opl.max" test="count(netex:TransportSubmode) &lt;= 1"><sch:name/> bevat element TransportSubmode vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.operationalContext.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:VehicleMode or self::netex:TransportSubmode] return concat(local-name($c), ' '), ''), '^(?:VehicleMode (?:TransportSubmode )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:VehicleMode or self::netex:TransportSubmode] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:OperationalContextRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:OperationalNumber">
      <sch:assert id="XSD.string.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Operator">
      <sch:assert id="XSD.operator.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:CustomerServiceContactDetails)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:CustomerServiceContactDetails)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.operator.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.operator.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.operator.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.operator.min.ShortName" diagnostics="opl.min" test="exists(netex:ShortName)"><sch:name/> mist het verplichte element ShortName</sch:assert>
      <sch:assert id="XSD.operator.max.ShortName" diagnostics="opl.max" test="count(netex:ShortName) &lt;= 1"><sch:name/> bevat element ShortName vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.operator.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.operator.max.CustomerServiceContactDetails" diagnostics="opl.max" test="count(netex:CustomerServiceContactDetails) &lt;= 1"><sch:name/> bevat element CustomerServiceContactDetails vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.operator.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:CustomerServiceContactDetails] return concat(local-name($c), ' '), ''), '^(?:Name ShortName (?:Description )?(?:CustomerServiceContactDetails )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:CustomerServiceContactDetails] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:OperatorRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ParticipantRef">
      <sch:assert id="XSD.NMTOKEN.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PassengerCapacity">
      <sch:assert id="XSD.PassengerCapacity.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:FareClass or self::netex:TotalCapacity or self::netex:SeatingCapacity or self::netex:StandingCapacity or self::netex:SpecialPlaceCapacity or self::netex:PushchairCapacity or self::netex:WheelchairPlaceCapacity)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:FareClass or self::netex:TotalCapacity or self::netex:SeatingCapacity or self::netex:StandingCapacity or self::netex:SpecialPlaceCapacity or self::netex:PushchairCapacity or self::netex:WheelchairPlaceCapacity)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.PassengerCapacity.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.PassengerCapacity.max.FareClass" diagnostics="opl.max" test="count(netex:FareClass) &lt;= 1"><sch:name/> bevat element FareClass vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.PassengerCapacity.max.TotalCapacity" diagnostics="opl.max" test="count(netex:TotalCapacity) &lt;= 1"><sch:name/> bevat element TotalCapacity vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.PassengerCapacity.max.SeatingCapacity" diagnostics="opl.max" test="count(netex:SeatingCapacity) &lt;= 1"><sch:name/> bevat element SeatingCapacity vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.PassengerCapacity.max.StandingCapacity" diagnostics="opl.max" test="count(netex:StandingCapacity) &lt;= 1"><sch:name/> bevat element StandingCapacity vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.PassengerCapacity.max.SpecialPlaceCapacity" diagnostics="opl.max" test="count(netex:SpecialPlaceCapacity) &lt;= 1"><sch:name/> bevat element SpecialPlaceCapacity vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.PassengerCapacity.max.PushchairCapacity" diagnostics="opl.max" test="count(netex:PushchairCapacity) &lt;= 1"><sch:name/> bevat element PushchairCapacity vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.PassengerCapacity.max.WheelchairPlaceCapacity" diagnostics="opl.max" test="count(netex:WheelchairPlaceCapacity) &lt;= 1"><sch:name/> bevat element WheelchairPlaceCapacity vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.PassengerCapacity.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:FareClass or self::netex:TotalCapacity or self::netex:SeatingCapacity or self::netex:StandingCapacity or self::netex:SpecialPlaceCapacity or self::netex:PushchairCapacity or self::netex:WheelchairPlaceCapacity] return concat(local-name($c), ' '), ''), '^(?:(?:FareClass )?(?:TotalCapacity )?(?:SeatingCapacity )?(?:StandingCapacity )?(?:SpecialPlaceCapacity )?(?:PushchairCapacity )?(?:WheelchairPlaceCapacity )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:FareClass or self::netex:TotalCapacity or self::netex:SeatingCapacity or self::netex:StandingCapacity or self::netex:SpecialPlaceCapacity or self::netex:PushchairCapacity or self::netex:WheelchairPlaceCapacity] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PassengerCapacityRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PassengerCommsFacilityList">
      <sch:assert id="XSD.PassengerCommsFacilityList.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PassengerStopAssignment">
      <sch:assert id="XSD.passengerStopAssignment.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:ScheduledStopPointRef or self::netex:StopPlaceRef or self::netex:QuayRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:ScheduledStopPointRef or self::netex:StopPlaceRef or self::netex:QuayRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.passengerStopAssignment.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.passengerStopAssignment.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.passengerStopAssignment.min.ScheduledStopPointRef" diagnostics="opl.min" test="exists(netex:ScheduledStopPointRef)"><sch:name/> mist het verplichte element ScheduledStopPointRef</sch:assert>
      <sch:assert id="XSD.passengerStopAssignment.max.ScheduledStopPointRef" diagnostics="opl.max" test="count(netex:ScheduledStopPointRef) &lt;= 1"><sch:name/> bevat element ScheduledStopPointRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.passengerStopAssignment.max.StopPlaceRef" diagnostics="opl.max" test="count(netex:StopPlaceRef) &lt;= 1"><sch:name/> bevat element StopPlaceRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.passengerStopAssignment.max.QuayRef" diagnostics="opl.max" test="count(netex:QuayRef) &lt;= 1"><sch:name/> bevat element QuayRef vaker dan toegestaan (1x)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Phone">
      <sch:assert id="XSD.PhoneType.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PointOnLink">
      <sch:assert id="XSD.pointOnLink.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:DistanceFromStart or self::netex:ActivationPointRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:DistanceFromStart or self::netex:ActivationPointRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.pointOnLink.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.pointOnLink.min.DistanceFromStart" diagnostics="opl.min" test="exists(netex:DistanceFromStart)"><sch:name/> mist het verplichte element DistanceFromStart</sch:assert>
      <sch:assert id="XSD.pointOnLink.max.DistanceFromStart" diagnostics="opl.max" test="count(netex:DistanceFromStart) &lt;= 1"><sch:name/> bevat element DistanceFromStart vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.pointOnLink.min.ActivationPointRef" diagnostics="opl.min" test="exists(netex:ActivationPointRef)"><sch:name/> mist het verplichte element ActivationPointRef</sch:assert>
      <sch:assert id="XSD.pointOnLink.max.ActivationPointRef" diagnostics="opl.max" test="count(netex:ActivationPointRef) &lt;= 1"><sch:name/> bevat element ActivationPointRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.pointOnLink.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:DistanceFromStart or self::netex:ActivationPointRef] return concat(local-name($c), ' '), ''), '^(?:DistanceFromStart ActivationPointRef )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:DistanceFromStart or self::netex:ActivationPointRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PointOnRoute">
      <sch:assert id="XSD.pointOnRoute.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:RoutePointRef or self::netex:OnwardRouteLinkRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:RoutePointRef or self::netex:OnwardRouteLinkRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.pointOnRoute.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.pointOnRoute.min.RoutePointRef" diagnostics="opl.min" test="exists(netex:RoutePointRef)"><sch:name/> mist het verplichte element RoutePointRef</sch:assert>
      <sch:assert id="XSD.pointOnRoute.max.RoutePointRef" diagnostics="opl.max" test="count(netex:RoutePointRef) &lt;= 1"><sch:name/> bevat element RoutePointRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.pointOnRoute.max.OnwardRouteLinkRef" diagnostics="opl.max" test="count(netex:OnwardRouteLinkRef) &lt;= 1"><sch:name/> bevat element OnwardRouteLinkRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.pointOnRoute.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:RoutePointRef or self::netex:OnwardRouteLinkRef] return concat(local-name($c), ' '), ''), '^(?:RoutePointRef (?:OnwardRouteLinkRef )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:RoutePointRef or self::netex:OnwardRouteLinkRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PointProjection">
      <sch:assert id="XSD.pointProjection.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:ProjectToPointRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:ProjectToPointRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.pointProjection.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.pointProjection.min.ProjectToPointRef" diagnostics="opl.min" test="exists(netex:ProjectToPointRef)"><sch:name/> mist het verplichte element ProjectToPointRef</sch:assert>
      <sch:assert id="XSD.pointProjection.max.ProjectToPointRef" diagnostics="opl.max" test="count(netex:ProjectToPointRef) &lt;= 1"><sch:name/> bevat element ProjectToPointRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.pointProjection.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:ProjectToPointRef] return concat(local-name($c), ' '), ''), '^(?:ProjectToPointRef )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:ProjectToPointRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PointStandingForAZone">
      <sch:assert id="XSD.boolean.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PreparationDuration">
      <sch:assert id="XSD.duration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Presentation">
      <sch:assert id="XSD.PresentationStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Colour or self::netex:TextColour or self::netex:infoLinks)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Colour or self::netex:TextColour or self::netex:infoLinks)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.PresentationStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.PresentationStructure.max.Colour" diagnostics="opl.max" test="count(netex:Colour) &lt;= 1"><sch:name/> bevat element Colour vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.PresentationStructure.max.TextColour" diagnostics="opl.max" test="count(netex:TextColour) &lt;= 1"><sch:name/> bevat element TextColour vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.PresentationStructure.max.infoLinks" diagnostics="opl.max" test="count(netex:infoLinks) &lt;= 1"><sch:name/> bevat element infoLinks vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.PresentationStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Colour or self::netex:TextColour or self::netex:infoLinks] return concat(local-name($c), ' '), ''), '^(?:(?:Colour )?(?:TextColour )?(?:infoLinks )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Colour or self::netex:TextColour or self::netex:infoLinks] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Print">
      <sch:assert id="XSD.boolean.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PrivateCode">
      <sch:assert id="XSD.PrivateCodeStructure.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ProjectToPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PropertyOfDay">
      <sch:assert id="XSD.propertyOfDay.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:DaysOfWeek or self::netex:WeeksOfMonth or self::netex:DayOfYear or self::netex:HolidayTypes or self::netex:Seasons or self::netex:Tides or self::netex:DayEvent or self::netex:Crowding)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:DaysOfWeek or self::netex:WeeksOfMonth or self::netex:DayOfYear or self::netex:HolidayTypes or self::netex:Seasons or self::netex:Tides or self::netex:DayEvent or self::netex:Crowding)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.propertyOfDay.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.propertyOfDay.max.DaysOfWeek" diagnostics="opl.max" test="count(netex:DaysOfWeek) &lt;= 1"><sch:name/> bevat element DaysOfWeek vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.propertyOfDay.max.WeeksOfMonth" diagnostics="opl.max" test="count(netex:WeeksOfMonth) &lt;= 1"><sch:name/> bevat element WeeksOfMonth vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.propertyOfDay.max.DayOfYear" diagnostics="opl.max" test="count(netex:DayOfYear) &lt;= 1"><sch:name/> bevat element DayOfYear vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.propertyOfDay.max.HolidayTypes" diagnostics="opl.max" test="count(netex:HolidayTypes) &lt;= 1"><sch:name/> bevat element HolidayTypes vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.propertyOfDay.max.Seasons" diagnostics="opl.max" test="count(netex:Seasons) &lt;= 1"><sch:name/> bevat element Seasons vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.propertyOfDay.max.Tides" diagnostics="opl.max" test="count(netex:Tides) &lt;= 1"><sch:name/> bevat element Tides vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.propertyOfDay.max.DayEvent" diagnostics="opl.max" test="count(netex:DayEvent) &lt;= 1"><sch:name/> bevat element DayEvent vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.propertyOfDay.max.Crowding" diagnostics="opl.max" test="count(netex:Crowding) &lt;= 1"><sch:name/> bevat element Crowding vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.propertyOfDay.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:DaysOfWeek or self::netex:WeeksOfMonth or self::netex:DayOfYear or self::netex:HolidayTypes or self::netex:Seasons or self::netex:Tides or self::netex:DayEvent or self::netex:Crowding] return concat(local-name($c), ' '), ''), '^(?:(?:DaysOfWeek )?(?:WeeksOfMonth )?(?:DayOfYear )?(?:HolidayTypes )?(?:Seasons )?(?:Tides )?(?:DayEvent )?(?:Crowding )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:DaysOfWeek or self::netex:WeeksOfMonth or self::netex:DayOfYear or self::netex:HolidayTypes or self::netex:Seasons or self::netex:Tides or self::netex:DayEvent or self::netex:Crowding] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PropulsionType">
      <sch:assert id="XSD.PropulsionTypeEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PublicationTimestamp">
      <sch:assert id="XSD.dateTime.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:PushchairCapacity">
      <sch:assert id="XSD.nonNegativeInteger.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:QuayRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RailSubmode">
      <sch:assert id="XSD.RailSubmodeEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RegistrationNumber">
      <sch:assert id="XSD.string.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ResourceFrame">
      <sch:assert id="XSD.resourceFrame.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:TypeOfFrameRef or self::netex:dataSources or self::netex:responsibilitySets or self::netex:typesOfValue or self::netex:organisations or self::netex:operationalContexts or self::netex:vehicleTypes or self::netex:vehicles or self::netex:zones)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:TypeOfFrameRef or self::netex:dataSources or self::netex:responsibilitySets or self::netex:typesOfValue or self::netex:organisations or self::netex:operationalContexts or self::netex:vehicleTypes or self::netex:vehicles or self::netex:zones)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.resourceFrame.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.resourceFrame.min.TypeOfFrameRef" diagnostics="opl.min" test="exists(netex:TypeOfFrameRef)"><sch:name/> mist het verplichte element TypeOfFrameRef</sch:assert>
      <sch:assert id="XSD.resourceFrame.max.TypeOfFrameRef" diagnostics="opl.max" test="count(netex:TypeOfFrameRef) &lt;= 1"><sch:name/> bevat element TypeOfFrameRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.resourceFrame.min.dataSources" diagnostics="opl.min" test="exists(netex:dataSources)"><sch:name/> mist het verplichte element dataSources</sch:assert>
      <sch:assert id="XSD.resourceFrame.max.dataSources" diagnostics="opl.max" test="count(netex:dataSources) &lt;= 1"><sch:name/> bevat element dataSources vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.resourceFrame.min.responsibilitySets" diagnostics="opl.min" test="exists(netex:responsibilitySets)"><sch:name/> mist het verplichte element responsibilitySets</sch:assert>
      <sch:assert id="XSD.resourceFrame.max.responsibilitySets" diagnostics="opl.max" test="count(netex:responsibilitySets) &lt;= 1"><sch:name/> bevat element responsibilitySets vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.resourceFrame.max.typesOfValue" diagnostics="opl.max" test="count(netex:typesOfValue) &lt;= 1"><sch:name/> bevat element typesOfValue vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.resourceFrame.min.organisations" diagnostics="opl.min" test="exists(netex:organisations)"><sch:name/> mist het verplichte element organisations</sch:assert>
      <sch:assert id="XSD.resourceFrame.max.organisations" diagnostics="opl.max" test="count(netex:organisations) &lt;= 1"><sch:name/> bevat element organisations vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.resourceFrame.max.operationalContexts" diagnostics="opl.max" test="count(netex:operationalContexts) &lt;= 1"><sch:name/> bevat element operationalContexts vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.resourceFrame.min.vehicleTypes" diagnostics="opl.min" test="exists(netex:vehicleTypes)"><sch:name/> mist het verplichte element vehicleTypes</sch:assert>
      <sch:assert id="XSD.resourceFrame.max.vehicleTypes" diagnostics="opl.max" test="count(netex:vehicleTypes) &lt;= 1"><sch:name/> bevat element vehicleTypes vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.resourceFrame.max.vehicles" diagnostics="opl.max" test="count(netex:vehicles) &lt;= 1"><sch:name/> bevat element vehicles vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.resourceFrame.max.zones" diagnostics="opl.max" test="count(netex:zones) &lt;= 1"><sch:name/> bevat element zones vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.resourceFrame.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:TypeOfFrameRef or self::netex:dataSources or self::netex:responsibilitySets or self::netex:typesOfValue or self::netex:organisations or self::netex:operationalContexts or self::netex:vehicleTypes or self::netex:vehicles or self::netex:zones] return concat(local-name($c), ' '), ''), '^(?:TypeOfFrameRef dataSources responsibilitySets (?:typesOfValue )?organisations (?:operationalContexts )?vehicleTypes (?:vehicles )?(?:zones )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:TypeOfFrameRef or self::netex:dataSources or self::netex:responsibilitySets or self::netex:typesOfValue or self::netex:organisations or self::netex:operationalContexts or self::netex:vehicleTypes or self::netex:vehicles or self::netex:zones] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ResponsibilityRoleAssignment">
      <sch:assert id="XSD.responsibilityRoleAssignment.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:StakeholderRoleType or self::netex:TypeOfResponsibilityRoleRef or self::netex:ResponsibleOrganisationRef or self::netex:ResponsibleAreaRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:StakeholderRoleType or self::netex:TypeOfResponsibilityRoleRef or self::netex:ResponsibleOrganisationRef or self::netex:ResponsibleAreaRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.responsibilityRoleAssignment.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.responsibilityRoleAssignment.max.StakeholderRoleType" diagnostics="opl.max" test="count(netex:StakeholderRoleType) &lt;= 1"><sch:name/> bevat element StakeholderRoleType vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.responsibilityRoleAssignment.max.TypeOfResponsibilityRoleRef" diagnostics="opl.max" test="count(netex:TypeOfResponsibilityRoleRef) &lt;= 1"><sch:name/> bevat element TypeOfResponsibilityRoleRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.responsibilityRoleAssignment.max.ResponsibleOrganisationRef" diagnostics="opl.max" test="count(netex:ResponsibleOrganisationRef) &lt;= 1"><sch:name/> bevat element ResponsibleOrganisationRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.responsibilityRoleAssignment.max.ResponsibleAreaRef" diagnostics="opl.max" test="count(netex:ResponsibleAreaRef) &lt;= 1"><sch:name/> bevat element ResponsibleAreaRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.responsibilityRoleAssignment.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:StakeholderRoleType or self::netex:TypeOfResponsibilityRoleRef or self::netex:ResponsibleOrganisationRef or self::netex:ResponsibleAreaRef] return concat(local-name($c), ' '), ''), '^(?:(?:StakeholderRoleType )?(?:TypeOfResponsibilityRoleRef )?(?:ResponsibleOrganisationRef )?(?:ResponsibleAreaRef )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:StakeholderRoleType or self::netex:TypeOfResponsibilityRoleRef or self::netex:ResponsibleOrganisationRef or self::netex:ResponsibleAreaRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ResponsibilitySet">
      <sch:assert id="XSD.responsibilitySet.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:roles)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:roles)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.responsibilitySet.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.responsibilitySet.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.responsibilitySet.min.roles" diagnostics="opl.min" test="exists(netex:roles)"><sch:name/> mist het verplichte element roles</sch:assert>
      <sch:assert id="XSD.responsibilitySet.max.roles" diagnostics="opl.max" test="count(netex:roles) &lt;= 1"><sch:name/> bevat element roles vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.responsibilitySet.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:roles] return concat(local-name($c), ' '), ''), '^(?:(?:Name )?roles )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:roles] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ResponsibleAreaRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ResponsibleOrganisationRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure-with-class.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ReversingDirection">
      <sch:assert id="XSD.boolean.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RhythmicalJourneyGroup">
      <sch:assert id="XSD.rhythmicalJourneyGroup.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Description or self::netex:FirstDepartureTime or self::netex:FirstDayOffset or self::netex:LastDepartureTime or self::netex:LastDayOffset or self::netex:timebands)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Description or self::netex:FirstDepartureTime or self::netex:FirstDayOffset or self::netex:LastDepartureTime or self::netex:LastDayOffset or self::netex:timebands)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.rhythmicalJourneyGroup.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.rhythmicalJourneyGroup.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.rhythmicalJourneyGroup.min.FirstDepartureTime" diagnostics="opl.min" test="exists(netex:FirstDepartureTime)"><sch:name/> mist het verplichte element FirstDepartureTime</sch:assert>
      <sch:assert id="XSD.rhythmicalJourneyGroup.max.FirstDepartureTime" diagnostics="opl.max" test="count(netex:FirstDepartureTime) &lt;= 1"><sch:name/> bevat element FirstDepartureTime vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.rhythmicalJourneyGroup.max.FirstDayOffset" diagnostics="opl.max" test="count(netex:FirstDayOffset) &lt;= 1"><sch:name/> bevat element FirstDayOffset vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.rhythmicalJourneyGroup.min.LastDepartureTime" diagnostics="opl.min" test="exists(netex:LastDepartureTime)"><sch:name/> mist het verplichte element LastDepartureTime</sch:assert>
      <sch:assert id="XSD.rhythmicalJourneyGroup.max.LastDepartureTime" diagnostics="opl.max" test="count(netex:LastDepartureTime) &lt;= 1"><sch:name/> bevat element LastDepartureTime vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.rhythmicalJourneyGroup.max.LastDayOffset" diagnostics="opl.max" test="count(netex:LastDayOffset) &lt;= 1"><sch:name/> bevat element LastDayOffset vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.rhythmicalJourneyGroup.min.timebands" diagnostics="opl.min" test="exists(netex:timebands)"><sch:name/> mist het verplichte element timebands</sch:assert>
      <sch:assert id="XSD.rhythmicalJourneyGroup.max.timebands" diagnostics="opl.max" test="count(netex:timebands) &lt;= 1"><sch:name/> bevat element timebands vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.rhythmicalJourneyGroup.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Description or self::netex:FirstDepartureTime or self::netex:FirstDayOffset or self::netex:LastDepartureTime or self::netex:LastDayOffset or self::netex:timebands] return concat(local-name($c), ' '), ''), '^(?:(?:Description )?FirstDepartureTime (?:FirstDayOffset )?LastDepartureTime (?:LastDayOffset )?timebands )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Description or self::netex:FirstDepartureTime or self::netex:FirstDayOffset or self::netex:LastDepartureTime or self::netex:LastDayOffset or self::netex:timebands] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Route">
      <sch:assert id="XSD.route.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.route.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.route.max.LineRef" diagnostics="opl.max" test="count(netex:LineRef) &lt;= 1"><sch:name/> bevat element LineRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.route.min.DirectionType" diagnostics="opl.min" test="exists(netex:DirectionType)"><sch:name/> mist het verplichte element DirectionType</sch:assert>
      <sch:assert id="XSD.route.max.DirectionType" diagnostics="opl.max" test="count(netex:DirectionType) &lt;= 1"><sch:name/> bevat element DirectionType vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.route.min.pointsInSequence" diagnostics="opl.min" test="exists(netex:pointsInSequence)"><sch:name/> mist het verplichte element pointsInSequence</sch:assert>
      <sch:assert id="XSD.route.max.pointsInSequence" diagnostics="opl.max" test="count(netex:pointsInSequence) &lt;= 1"><sch:name/> bevat element pointsInSequence vaker dan toegestaan (1x)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RouteLink">
      <sch:assert id="XSD.routeLink.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Distance or self::gml:LineString or self::netex:passingThrough or self::netex:FromPointRef or self::netex:ToPointRef or self::netex:OperationalContextRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Distance or self::gml:LineString or self::netex:passingThrough or self::netex:FromPointRef or self::netex:ToPointRef or self::netex:OperationalContextRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.routeLink.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.routeLink.max.Distance" diagnostics="opl.max" test="count(netex:Distance) &lt;= 1"><sch:name/> bevat element Distance vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.routeLink.min.LineString" diagnostics="opl.min" test="exists(gml:LineString)"><sch:name/> mist het verplichte element LineString</sch:assert>
      <sch:assert id="XSD.routeLink.max.LineString" diagnostics="opl.max" test="count(gml:LineString) &lt;= 1"><sch:name/> bevat element LineString vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.routeLink.max.passingThrough" diagnostics="opl.max" test="count(netex:passingThrough) &lt;= 1"><sch:name/> bevat element passingThrough vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.routeLink.min.FromPointRef" diagnostics="opl.min" test="exists(netex:FromPointRef)"><sch:name/> mist het verplichte element FromPointRef</sch:assert>
      <sch:assert id="XSD.routeLink.max.FromPointRef" diagnostics="opl.max" test="count(netex:FromPointRef) &lt;= 1"><sch:name/> bevat element FromPointRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.routeLink.min.ToPointRef" diagnostics="opl.min" test="exists(netex:ToPointRef)"><sch:name/> mist het verplichte element ToPointRef</sch:assert>
      <sch:assert id="XSD.routeLink.max.ToPointRef" diagnostics="opl.max" test="count(netex:ToPointRef) &lt;= 1"><sch:name/> bevat element ToPointRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.routeLink.max.OperationalContextRef" diagnostics="opl.max" test="count(netex:OperationalContextRef) &lt;= 1"><sch:name/> bevat element OperationalContextRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.routeLink.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Distance or self::gml:LineString or self::netex:passingThrough or self::netex:FromPointRef or self::netex:ToPointRef or self::netex:OperationalContextRef] return concat(local-name($c), ' '), ''), '^(?:(?:Distance )?LineString (?:passingThrough )?FromPointRef ToPointRef (?:OperationalContextRef )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Distance or self::gml:LineString or self::netex:passingThrough or self::netex:FromPointRef or self::netex:ToPointRef or self::netex:OperationalContextRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RoutePoint">
      <sch:assert id="XSD.routePoint.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Location)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Location)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.routePoint.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.routePoint.min.Location" diagnostics="opl.min" test="exists(netex:Location)"><sch:name/> mist het verplichte element Location</sch:assert>
      <sch:assert id="XSD.routePoint.max.Location" diagnostics="opl.max" test="count(netex:Location) &lt;= 1"><sch:name/> bevat element Location vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.routePoint.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Location] return concat(local-name($c), ' '), ''), '^(?:Location )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Location] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RoutePointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RouteRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:RunTime">
      <sch:assert id="XSD.duration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SanitaryFacilityList">
      <sch:assert id="XSD.SanitaryFacilityList.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ScheduledHeadwayInterval">
      <sch:assert id="XSD.duration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ScheduledStopPoint">
      <sch:assert id="XSD.scheduledStopPoint.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:privateCodes or self::netex:Name or self::netex:Location or self::netex:projections or self::netex:stopAreas or self::netex:tariffZones or self::netex:ForAlighting or self::netex:ForBoarding or self::netex:TopographicPlaceView)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:privateCodes or self::netex:Name or self::netex:Location or self::netex:projections or self::netex:stopAreas or self::netex:tariffZones or self::netex:ForAlighting or self::netex:ForBoarding or self::netex:TopographicPlaceView)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.scheduledStopPoint.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.scheduledStopPoint.max.privateCodes" diagnostics="opl.max" test="count(netex:privateCodes) &lt;= 1"><sch:name/> bevat element privateCodes vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.scheduledStopPoint.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.scheduledStopPoint.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.scheduledStopPoint.max.Location" diagnostics="opl.max" test="count(netex:Location) &lt;= 1"><sch:name/> bevat element Location vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.scheduledStopPoint.max.projections" diagnostics="opl.max" test="count(netex:projections) &lt;= 1"><sch:name/> bevat element projections vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.scheduledStopPoint.max.stopAreas" diagnostics="opl.max" test="count(netex:stopAreas) &lt;= 1"><sch:name/> bevat element stopAreas vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.scheduledStopPoint.max.tariffZones" diagnostics="opl.max" test="count(netex:tariffZones) &lt;= 1"><sch:name/> bevat element tariffZones vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.scheduledStopPoint.max.ForAlighting" diagnostics="opl.max" test="count(netex:ForAlighting) &lt;= 1"><sch:name/> bevat element ForAlighting vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.scheduledStopPoint.max.ForBoarding" diagnostics="opl.max" test="count(netex:ForBoarding) &lt;= 1"><sch:name/> bevat element ForBoarding vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.scheduledStopPoint.max.TopographicPlaceView" diagnostics="opl.max" test="count(netex:TopographicPlaceView) &lt;= 1"><sch:name/> bevat element TopographicPlaceView vaker dan toegestaan (1x)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ScheduledStopPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Seasons">
      <sch:assert id="XSD.SeasonsListOfEnumerations.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SeatingCapacity">
      <sch:assert id="XSD.nonNegativeInteger.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SelfPropelled">
      <sch:assert id="XSD.boolean.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceCalendarFrame">
      <sch:assert id="XSD.serviceCalendarFrame.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:TypeOfFrameRef or self::netex:dayTypes or self::netex:timebands or self::netex:dayTypeAssignments)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:TypeOfFrameRef or self::netex:dayTypes or self::netex:timebands or self::netex:dayTypeAssignments)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.serviceCalendarFrame.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.serviceCalendarFrame.min.TypeOfFrameRef" diagnostics="opl.min" test="exists(netex:TypeOfFrameRef)"><sch:name/> mist het verplichte element TypeOfFrameRef</sch:assert>
      <sch:assert id="XSD.serviceCalendarFrame.max.TypeOfFrameRef" diagnostics="opl.max" test="count(netex:TypeOfFrameRef) &lt;= 1"><sch:name/> bevat element TypeOfFrameRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceCalendarFrame.min.dayTypes" diagnostics="opl.min" test="exists(netex:dayTypes)"><sch:name/> mist het verplichte element dayTypes</sch:assert>
      <sch:assert id="XSD.serviceCalendarFrame.max.dayTypes" diagnostics="opl.max" test="count(netex:dayTypes) &lt;= 1"><sch:name/> bevat element dayTypes vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceCalendarFrame.max.timebands" diagnostics="opl.max" test="count(netex:timebands) &lt;= 1"><sch:name/> bevat element timebands vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceCalendarFrame.min.dayTypeAssignments" diagnostics="opl.min" test="exists(netex:dayTypeAssignments)"><sch:name/> mist het verplichte element dayTypeAssignments</sch:assert>
      <sch:assert id="XSD.serviceCalendarFrame.max.dayTypeAssignments" diagnostics="opl.max" test="count(netex:dayTypeAssignments) &lt;= 1"><sch:name/> bevat element dayTypeAssignments vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceCalendarFrame.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:TypeOfFrameRef or self::netex:dayTypes or self::netex:timebands or self::netex:dayTypeAssignments] return concat(local-name($c), ' '), ''), '^(?:TypeOfFrameRef dayTypes (?:timebands )?dayTypeAssignments )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:TypeOfFrameRef or self::netex:dayTypes or self::netex:timebands or self::netex:dayTypeAssignments] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceFacilitySet">
      <sch:assert id="XSD.serviceFacilitySet.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:MobilityFacilityList or self::netex:PassengerCommsFacilityList or self::netex:SanitaryFacilityList or self::netex:TicketingServiceFacilityList or self::netex:VehicleAccessFacilityList)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:MobilityFacilityList or self::netex:PassengerCommsFacilityList or self::netex:SanitaryFacilityList or self::netex:TicketingServiceFacilityList or self::netex:VehicleAccessFacilityList)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.serviceFacilitySet.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.serviceFacilitySet.max.MobilityFacilityList" diagnostics="opl.max" test="count(netex:MobilityFacilityList) &lt;= 1"><sch:name/> bevat element MobilityFacilityList vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceFacilitySet.max.PassengerCommsFacilityList" diagnostics="opl.max" test="count(netex:PassengerCommsFacilityList) &lt;= 1"><sch:name/> bevat element PassengerCommsFacilityList vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceFacilitySet.max.SanitaryFacilityList" diagnostics="opl.max" test="count(netex:SanitaryFacilityList) &lt;= 1"><sch:name/> bevat element SanitaryFacilityList vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceFacilitySet.max.TicketingServiceFacilityList" diagnostics="opl.max" test="count(netex:TicketingServiceFacilityList) &lt;= 1"><sch:name/> bevat element TicketingServiceFacilityList vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceFacilitySet.min.VehicleAccessFacilityList" diagnostics="opl.min" test="exists(netex:VehicleAccessFacilityList)"><sch:name/> mist het verplichte element VehicleAccessFacilityList</sch:assert>
      <sch:assert id="XSD.serviceFacilitySet.max.VehicleAccessFacilityList" diagnostics="opl.max" test="count(netex:VehicleAccessFacilityList) &lt;= 1"><sch:name/> bevat element VehicleAccessFacilityList vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceFacilitySet.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:MobilityFacilityList or self::netex:PassengerCommsFacilityList or self::netex:SanitaryFacilityList or self::netex:TicketingServiceFacilityList or self::netex:VehicleAccessFacilityList] return concat(local-name($c), ' '), ''), '^(?:(?:MobilityFacilityList )?(?:PassengerCommsFacilityList )?(?:SanitaryFacilityList )?(?:TicketingServiceFacilityList )?VehicleAccessFacilityList )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:MobilityFacilityList or self::netex:PassengerCommsFacilityList or self::netex:SanitaryFacilityList or self::netex:TicketingServiceFacilityList or self::netex:VehicleAccessFacilityList] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceFrame">
      <sch:assert id="XSD.serviceFrame.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:TypeOfFrameRef or self::netex:FrameDefaults or self::netex:routePoints or self::netex:routeLinks or self::netex:routes or self::netex:lines or self::netex:groupsOfLines or self::netex:destinationDisplays or self::netex:scheduledStopPoints or self::netex:stopAreas or self::netex:stopAssignments or self::netex:timingPoints or self::netex:timingLinks or self::netex:journeyPatterns or self::netex:timeDemandTypes or self::netex:notices or self::netex:noticeAssignments)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:TypeOfFrameRef or self::netex:FrameDefaults or self::netex:routePoints or self::netex:routeLinks or self::netex:routes or self::netex:lines or self::netex:groupsOfLines or self::netex:destinationDisplays or self::netex:scheduledStopPoints or self::netex:stopAreas or self::netex:stopAssignments or self::netex:timingPoints or self::netex:timingLinks or self::netex:journeyPatterns or self::netex:timeDemandTypes or self::netex:notices or self::netex:noticeAssignments)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.serviceFrame.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.serviceFrame.min.TypeOfFrameRef" diagnostics="opl.min" test="exists(netex:TypeOfFrameRef)"><sch:name/> mist het verplichte element TypeOfFrameRef</sch:assert>
      <sch:assert id="XSD.serviceFrame.max.TypeOfFrameRef" diagnostics="opl.max" test="count(netex:TypeOfFrameRef) &lt;= 1"><sch:name/> bevat element TypeOfFrameRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceFrame.max.FrameDefaults" diagnostics="opl.max" test="count(netex:FrameDefaults) &lt;= 1"><sch:name/> bevat element FrameDefaults vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceFrame.max.routePoints" diagnostics="opl.max" test="count(netex:routePoints) &lt;= 1"><sch:name/> bevat element routePoints vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceFrame.max.routeLinks" diagnostics="opl.max" test="count(netex:routeLinks) &lt;= 1"><sch:name/> bevat element routeLinks vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceFrame.max.routes" diagnostics="opl.max" test="count(netex:routes) &lt;= 1"><sch:name/> bevat element routes vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceFrame.min.lines" diagnostics="opl.min" test="exists(netex:lines)"><sch:name/> mist het verplichte element lines</sch:assert>
      <sch:assert id="XSD.serviceFrame.max.lines" diagnostics="opl.max" test="count(netex:lines) &lt;= 1"><sch:name/> bevat element lines vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceFrame.max.groupsOfLines" diagnostics="opl.max" test="count(netex:groupsOfLines) &lt;= 1"><sch:name/> bevat element groupsOfLines vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceFrame.max.destinationDisplays" diagnostics="opl.max" test="count(netex:destinationDisplays) &lt;= 1"><sch:name/> bevat element destinationDisplays vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceFrame.min.scheduledStopPoints" diagnostics="opl.min" test="exists(netex:scheduledStopPoints)"><sch:name/> mist het verplichte element scheduledStopPoints</sch:assert>
      <sch:assert id="XSD.serviceFrame.max.scheduledStopPoints" diagnostics="opl.max" test="count(netex:scheduledStopPoints) &lt;= 1"><sch:name/> bevat element scheduledStopPoints vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceFrame.max.stopAreas" diagnostics="opl.max" test="count(netex:stopAreas) &lt;= 1"><sch:name/> bevat element stopAreas vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceFrame.min.stopAssignments" diagnostics="opl.min" test="exists(netex:stopAssignments)"><sch:name/> mist het verplichte element stopAssignments</sch:assert>
      <sch:assert id="XSD.serviceFrame.max.stopAssignments" diagnostics="opl.max" test="count(netex:stopAssignments) &lt;= 1"><sch:name/> bevat element stopAssignments vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceFrame.max.timingPoints" diagnostics="opl.max" test="count(netex:timingPoints) &lt;= 1"><sch:name/> bevat element timingPoints vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceFrame.max.timingLinks" diagnostics="opl.max" test="count(netex:timingLinks) &lt;= 1"><sch:name/> bevat element timingLinks vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceFrame.min.journeyPatterns" diagnostics="opl.min" test="exists(netex:journeyPatterns)"><sch:name/> mist het verplichte element journeyPatterns</sch:assert>
      <sch:assert id="XSD.serviceFrame.max.journeyPatterns" diagnostics="opl.max" test="count(netex:journeyPatterns) &lt;= 1"><sch:name/> bevat element journeyPatterns vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceFrame.max.timeDemandTypes" diagnostics="opl.max" test="count(netex:timeDemandTypes) &lt;= 1"><sch:name/> bevat element timeDemandTypes vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceFrame.max.notices" diagnostics="opl.max" test="count(netex:notices) &lt;= 1"><sch:name/> bevat element notices vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceFrame.max.noticeAssignments" diagnostics="opl.max" test="count(netex:noticeAssignments) &lt;= 1"><sch:name/> bevat element noticeAssignments vaker dan toegestaan (1x)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourney">
      <sch:assert id="XSD.serviceJourney.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.serviceJourney.max.validityConditions" diagnostics="opl.max" test="count(netex:validityConditions) &lt;= 1"><sch:name/> bevat element validityConditions vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourney.max.keyList" diagnostics="opl.max" test="count(netex:keyList) &lt;= 1"><sch:name/> bevat element keyList vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourney.max.privateCodes" diagnostics="opl.max" test="count(netex:privateCodes) &lt;= 1"><sch:name/> bevat element privateCodes vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourney.max.Monitored" diagnostics="opl.max" test="count(netex:Monitored) &lt;= 1"><sch:name/> bevat element Monitored vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourney.max.DepartureTime" diagnostics="opl.max" test="count(netex:DepartureTime) &lt;= 1"><sch:name/> bevat element DepartureTime vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourney.max.DepartureDayOffset" diagnostics="opl.max" test="count(netex:DepartureDayOffset) &lt;= 1"><sch:name/> bevat element DepartureDayOffset vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourney.max.dayTypes" diagnostics="opl.max" test="count(netex:dayTypes) &lt;= 1"><sch:name/> bevat element dayTypes vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourney.min.ServiceJourneyPatternRef" diagnostics="opl.min" test="exists(netex:ServiceJourneyPatternRef)"><sch:name/> mist het verplichte element ServiceJourneyPatternRef</sch:assert>
      <sch:assert id="XSD.serviceJourney.max.ServiceJourneyPatternRef" diagnostics="opl.max" test="count(netex:ServiceJourneyPatternRef) &lt;= 1"><sch:name/> bevat element ServiceJourneyPatternRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourney.max.TimeDemandTypeRef" diagnostics="opl.max" test="count(netex:TimeDemandTypeRef) &lt;= 1"><sch:name/> bevat element TimeDemandTypeRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourney.max.VehicleTypeRef" diagnostics="opl.max" test="count(netex:VehicleTypeRef) &lt;= 1"><sch:name/> bevat element VehicleTypeRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourney.max.OperatorRef" diagnostics="opl.max" test="count(netex:OperatorRef) &lt;= 1"><sch:name/> bevat element OperatorRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourney.max.Print" diagnostics="opl.max" test="count(netex:Print) &lt;= 1"><sch:name/> bevat element Print vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourney.max.Dynamic" diagnostics="opl.max" test="count(netex:Dynamic) &lt;= 1"><sch:name/> bevat element Dynamic vaker dan toegestaan (1x)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourneyInterchange">
      <sch:assert id="XSD.serviceJourneyInterchange.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:StaySeated or self::netex:Guaranteed or self::netex:FromPointRef or self::netex:ToPointRef or self::netex:FromJourneyRef or self::netex:ToJourneyRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:StaySeated or self::netex:Guaranteed or self::netex:FromPointRef or self::netex:ToPointRef or self::netex:FromJourneyRef or self::netex:ToJourneyRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.serviceJourneyInterchange.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.serviceJourneyInterchange.max.StaySeated" diagnostics="opl.max" test="count(netex:StaySeated) &lt;= 1"><sch:name/> bevat element StaySeated vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourneyInterchange.max.Guaranteed" diagnostics="opl.max" test="count(netex:Guaranteed) &lt;= 1"><sch:name/> bevat element Guaranteed vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourneyInterchange.min.FromPointRef" diagnostics="opl.min" test="exists(netex:FromPointRef)"><sch:name/> mist het verplichte element FromPointRef</sch:assert>
      <sch:assert id="XSD.serviceJourneyInterchange.max.FromPointRef" diagnostics="opl.max" test="count(netex:FromPointRef) &lt;= 1"><sch:name/> bevat element FromPointRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourneyInterchange.min.ToPointRef" diagnostics="opl.min" test="exists(netex:ToPointRef)"><sch:name/> mist het verplichte element ToPointRef</sch:assert>
      <sch:assert id="XSD.serviceJourneyInterchange.max.ToPointRef" diagnostics="opl.max" test="count(netex:ToPointRef) &lt;= 1"><sch:name/> bevat element ToPointRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourneyInterchange.min.FromJourneyRef" diagnostics="opl.min" test="exists(netex:FromJourneyRef)"><sch:name/> mist het verplichte element FromJourneyRef</sch:assert>
      <sch:assert id="XSD.serviceJourneyInterchange.max.FromJourneyRef" diagnostics="opl.max" test="count(netex:FromJourneyRef) &lt;= 1"><sch:name/> bevat element FromJourneyRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourneyInterchange.min.ToJourneyRef" diagnostics="opl.min" test="exists(netex:ToJourneyRef)"><sch:name/> mist het verplichte element ToJourneyRef</sch:assert>
      <sch:assert id="XSD.serviceJourneyInterchange.max.ToJourneyRef" diagnostics="opl.max" test="count(netex:ToJourneyRef) &lt;= 1"><sch:name/> bevat element ToJourneyRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourneyInterchange.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:StaySeated or self::netex:Guaranteed or self::netex:FromPointRef or self::netex:ToPointRef or self::netex:FromJourneyRef or self::netex:ToJourneyRef] return concat(local-name($c), ' '), ''), '^(?:(?:StaySeated )?(?:Guaranteed )?FromPointRef ToPointRef FromJourneyRef ToJourneyRef )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:StaySeated or self::netex:Guaranteed or self::netex:FromPointRef or self::netex:ToPointRef or self::netex:FromJourneyRef or self::netex:ToJourneyRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourneyPattern">
      <sch:assert id="XSD.serviceJourneyPattern.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:RouteRef or self::netex:DirectionType or self::netex:DestinationDisplayRef or self::netex:pointsInSequence)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:RouteRef or self::netex:DirectionType or self::netex:DestinationDisplayRef or self::netex:pointsInSequence)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.serviceJourneyPattern.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.serviceJourneyPattern.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourneyPattern.max.RouteRef" diagnostics="opl.max" test="count(netex:RouteRef) &lt;= 1"><sch:name/> bevat element RouteRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourneyPattern.max.DirectionType" diagnostics="opl.max" test="count(netex:DirectionType) &lt;= 1"><sch:name/> bevat element DirectionType vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourneyPattern.max.DestinationDisplayRef" diagnostics="opl.max" test="count(netex:DestinationDisplayRef) &lt;= 1"><sch:name/> bevat element DestinationDisplayRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.serviceJourneyPattern.min.pointsInSequence" diagnostics="opl.min" test="exists(netex:pointsInSequence)"><sch:name/> mist het verplichte element pointsInSequence</sch:assert>
      <sch:assert id="XSD.serviceJourneyPattern.max.pointsInSequence" diagnostics="opl.max" test="count(netex:pointsInSequence) &lt;= 1"><sch:name/> bevat element pointsInSequence vaker dan toegestaan (1x)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourneyPatternRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ServiceJourneyRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ShortName">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SideText">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SiteFrame">
      <sch:assert id="XSD.siteFrame.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:TypeOfFrameRef or self::netex:flexibleStopPlaces)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:TypeOfFrameRef or self::netex:flexibleStopPlaces)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.siteFrame.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.siteFrame.min.TypeOfFrameRef" diagnostics="opl.min" test="exists(netex:TypeOfFrameRef)"><sch:name/> mist het verplichte element TypeOfFrameRef</sch:assert>
      <sch:assert id="XSD.siteFrame.max.TypeOfFrameRef" diagnostics="opl.max" test="count(netex:TypeOfFrameRef) &lt;= 1"><sch:name/> bevat element TypeOfFrameRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.siteFrame.min.flexibleStopPlaces" diagnostics="opl.min" test="exists(netex:flexibleStopPlaces)"><sch:name/> mist het verplichte element flexibleStopPlaces</sch:assert>
      <sch:assert id="XSD.siteFrame.max.flexibleStopPlaces" diagnostics="opl.max" test="count(netex:flexibleStopPlaces) &lt;= 1"><sch:name/> bevat element flexibleStopPlaces vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.siteFrame.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:TypeOfFrameRef or self::netex:flexibleStopPlaces] return concat(local-name($c), ' '), ''), '^(?:TypeOfFrameRef flexibleStopPlaces )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:TypeOfFrameRef or self::netex:flexibleStopPlaces] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SpecialPlaceCapacity">
      <sch:assert id="XSD.nonNegativeInteger.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StakeholderRoleType">
      <sch:assert id="XSD.StakeholderRoleTypeListOfEnumerations.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StandingCapacity">
      <sch:assert id="XSD.nonNegativeInteger.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StartTime">
      <sch:assert id="XSD.time.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StartTimeDayOffset">
      <sch:assert id="XSD.integer.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StaySeated">
      <sch:assert id="XSD.boolean.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StepFreeAccess">
      <sch:assert id="XSD.LimitationStatusEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StopArea">
      <sch:assert id="XSD.stopArea.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:privateCodes or self::netex:Name or self::netex:PublicCode or self::netex:TopographicPlaceView)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:privateCodes or self::netex:Name or self::netex:PublicCode or self::netex:TopographicPlaceView)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.stopArea.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.stopArea.max.privateCodes" diagnostics="opl.max" test="count(netex:privateCodes) &lt;= 1"><sch:name/> bevat element privateCodes vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.stopArea.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.stopArea.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.stopArea.max.PublicCode" diagnostics="opl.max" test="count(netex:PublicCode) &lt;= 1"><sch:name/> bevat element PublicCode vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.stopArea.max.TopographicPlaceView" diagnostics="opl.max" test="count(netex:TopographicPlaceView) &lt;= 1"><sch:name/> bevat element TopographicPlaceView vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.stopArea.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:privateCodes or self::netex:Name or self::netex:PublicCode or self::netex:TopographicPlaceView] return concat(local-name($c), ' '), ''), '^(?:(?:privateCodes )?Name (?:PublicCode )?(?:TopographicPlaceView )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:privateCodes or self::netex:Name or self::netex:PublicCode or self::netex:TopographicPlaceView] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StopAreaRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StopPlaceRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:StopPointInJourneyPattern">
      <sch:assert id="XSD.stopPointInJourneyPattern.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.stopPointInJourneyPattern.min.ScheduledStopPointRef" diagnostics="opl.min" test="exists(netex:ScheduledStopPointRef)"><sch:name/> mist het verplichte element ScheduledStopPointRef</sch:assert>
      <sch:assert id="XSD.stopPointInJourneyPattern.max.ScheduledStopPointRef" diagnostics="opl.max" test="count(netex:ScheduledStopPointRef) &lt;= 1"><sch:name/> bevat element ScheduledStopPointRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.stopPointInJourneyPattern.max.OnwardTimingLinkRef" diagnostics="opl.max" test="count(netex:OnwardTimingLinkRef) &lt;= 1"><sch:name/> bevat element OnwardTimingLinkRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.stopPointInJourneyPattern.max.IsWaitPoint" diagnostics="opl.max" test="count(netex:IsWaitPoint) &lt;= 1"><sch:name/> bevat element IsWaitPoint vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.stopPointInJourneyPattern.max.ForAlighting" diagnostics="opl.max" test="count(netex:ForAlighting) &lt;= 1"><sch:name/> bevat element ForAlighting vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.stopPointInJourneyPattern.max.ForBoarding" diagnostics="opl.max" test="count(netex:ForBoarding) &lt;= 1"><sch:name/> bevat element ForBoarding vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.stopPointInJourneyPattern.max.DestinationDisplayRef" diagnostics="opl.max" test="count(netex:DestinationDisplayRef) &lt;= 1"><sch:name/> bevat element DestinationDisplayRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.stopPointInJourneyPattern.max.FlexiblePointProperties" diagnostics="opl.max" test="count(netex:FlexiblePointProperties) &lt;= 1"><sch:name/> bevat element FlexiblePointProperties vaker dan toegestaan (1x)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:SummerTimeZoneOffset">
      <sch:assert id="XSD.decimal.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TariffZone">
      <sch:assert id="XSD.tariffZone.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:ShortName or self::netex:Description)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:ShortName or self::netex:Description)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.tariffZone.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.tariffZone.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.tariffZone.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.tariffZone.min.ShortName" diagnostics="opl.min" test="exists(netex:ShortName)"><sch:name/> mist het verplichte element ShortName</sch:assert>
      <sch:assert id="XSD.tariffZone.max.ShortName" diagnostics="opl.max" test="count(netex:ShortName) &lt;= 1"><sch:name/> bevat element ShortName vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.tariffZone.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.tariffZone.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:Description] return concat(local-name($c), ' '), ''), '^(?:Name ShortName (?:Description )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:Description] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TariffZoneRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Text">
      <sch:assert id="XSD.MultilingualString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TextColour">
      <sch:assert id="XSD.ColourValueType.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TicketingServiceFacilityList">
      <sch:assert id="XSD.TicketingServiceFacilityList.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Tides">
      <sch:assert id="XSD.TidesListOfEnumerations.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimeDemandType">
      <sch:assert id="XSD.timeDemandType.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:runTimes or self::netex:waitTimes or self::netex:layovers)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:runTimes or self::netex:waitTimes or self::netex:layovers)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.timeDemandType.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.timeDemandType.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.timeDemandType.min.runTimes" diagnostics="opl.min" test="exists(netex:runTimes)"><sch:name/> mist het verplichte element runTimes</sch:assert>
      <sch:assert id="XSD.timeDemandType.max.runTimes" diagnostics="opl.max" test="count(netex:runTimes) &lt;= 1"><sch:name/> bevat element runTimes vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.timeDemandType.max.waitTimes" diagnostics="opl.max" test="count(netex:waitTimes) &lt;= 1"><sch:name/> bevat element waitTimes vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.timeDemandType.max.layovers" diagnostics="opl.max" test="count(netex:layovers) &lt;= 1"><sch:name/> bevat element layovers vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.timeDemandType.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:runTimes or self::netex:waitTimes or self::netex:layovers] return concat(local-name($c), ' '), ''), '^(?:(?:Name )?runTimes (?:waitTimes )?(?:layovers )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:runTimes or self::netex:waitTimes or self::netex:layovers] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimeDemandTypeRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimeZone">
      <sch:assert id="XSD.normalizedString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimeZoneOffset">
      <sch:assert id="XSD.decimal.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Timeband">
      <sch:assert id="XSD.timeband.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.timeband.min.StartTime" diagnostics="opl.min" test="exists(netex:StartTime)"><sch:name/> mist het verplichte element StartTime</sch:assert>
      <sch:assert id="XSD.timeband.max.StartTime" diagnostics="opl.max" test="count(netex:StartTime) &lt;= 1"><sch:name/> bevat element StartTime vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.timeband.min.EndTime" diagnostics="opl.min" test="exists(netex:EndTime)"><sch:name/> mist het verplichte element EndTime</sch:assert>
      <sch:assert id="XSD.timeband.max.EndTime" diagnostics="opl.max" test="count(netex:EndTime) &lt;= 1"><sch:name/> bevat element EndTime vaker dan toegestaan (1x)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimebandRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimetableFrame">
      <sch:assert id="XSD.timetableFrame.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.timetableFrame.min.TypeOfFrameRef" diagnostics="opl.min" test="exists(netex:TypeOfFrameRef)"><sch:name/> mist het verplichte element TypeOfFrameRef</sch:assert>
      <sch:assert id="XSD.timetableFrame.max.TypeOfFrameRef" diagnostics="opl.max" test="count(netex:TypeOfFrameRef) &lt;= 1"><sch:name/> bevat element TypeOfFrameRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.timetableFrame.max.Monitored" diagnostics="opl.max" test="count(netex:Monitored) &lt;= 1"><sch:name/> bevat element Monitored vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.timetableFrame.min.contentValidityConditions" diagnostics="opl.min" test="exists(netex:contentValidityConditions)"><sch:name/> mist het verplichte element contentValidityConditions</sch:assert>
      <sch:assert id="XSD.timetableFrame.max.contentValidityConditions" diagnostics="opl.max" test="count(netex:contentValidityConditions) &lt;= 1"><sch:name/> bevat element contentValidityConditions vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.timetableFrame.min.vehicleJourneys" diagnostics="opl.min" test="exists(netex:vehicleJourneys)"><sch:name/> mist het verplichte element vehicleJourneys</sch:assert>
      <sch:assert id="XSD.timetableFrame.max.vehicleJourneys" diagnostics="opl.max" test="count(netex:vehicleJourneys) &lt;= 1"><sch:name/> bevat element vehicleJourneys vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.timetableFrame.max.frequencyGroups" diagnostics="opl.max" test="count(netex:frequencyGroups) &lt;= 1"><sch:name/> bevat element frequencyGroups vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.timetableFrame.max.journeyInterchanges" diagnostics="opl.max" test="count(netex:journeyInterchanges) &lt;= 1"><sch:name/> bevat element journeyInterchanges vaker dan toegestaan (1x)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimingLink">
      <sch:assert id="XSD.timingLink.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Distance or self::netex:FromPointRef or self::netex:ToPointRef or self::netex:OperationalContextRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Distance or self::netex:FromPointRef or self::netex:ToPointRef or self::netex:OperationalContextRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.timingLink.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.timingLink.max.Distance" diagnostics="opl.max" test="count(netex:Distance) &lt;= 1"><sch:name/> bevat element Distance vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.timingLink.min.FromPointRef" diagnostics="opl.min" test="exists(netex:FromPointRef)"><sch:name/> mist het verplichte element FromPointRef</sch:assert>
      <sch:assert id="XSD.timingLink.max.FromPointRef" diagnostics="opl.max" test="count(netex:FromPointRef) &lt;= 1"><sch:name/> bevat element FromPointRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.timingLink.min.ToPointRef" diagnostics="opl.min" test="exists(netex:ToPointRef)"><sch:name/> mist het verplichte element ToPointRef</sch:assert>
      <sch:assert id="XSD.timingLink.max.ToPointRef" diagnostics="opl.max" test="count(netex:ToPointRef) &lt;= 1"><sch:name/> bevat element ToPointRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.timingLink.max.OperationalContextRef" diagnostics="opl.max" test="count(netex:OperationalContextRef) &lt;= 1"><sch:name/> bevat element OperationalContextRef vaker dan toegestaan (1x)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimingLinkRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimingPoint">
      <sch:assert id="XSD.timingPoint.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:privateCodes or self::netex:Name or self::netex:Location or self::netex:projections)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:privateCodes or self::netex:Name or self::netex:Location or self::netex:projections)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.timingPoint.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.timingPoint.max.privateCodes" diagnostics="opl.max" test="count(netex:privateCodes) &lt;= 1"><sch:name/> bevat element privateCodes vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.timingPoint.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.timingPoint.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.timingPoint.min.Location" diagnostics="opl.min" test="exists(netex:Location)"><sch:name/> mist het verplichte element Location</sch:assert>
      <sch:assert id="XSD.timingPoint.max.Location" diagnostics="opl.max" test="count(netex:Location) &lt;= 1"><sch:name/> bevat element Location vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.timingPoint.min.projections" diagnostics="opl.min" test="exists(netex:projections)"><sch:name/> mist het verplichte element projections</sch:assert>
      <sch:assert id="XSD.timingPoint.max.projections" diagnostics="opl.max" test="count(netex:projections) &lt;= 1"><sch:name/> bevat element projections vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.timingPoint.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:privateCodes or self::netex:Name or self::netex:Location or self::netex:projections] return concat(local-name($c), ' '), ''), '^(?:(?:privateCodes )?Name Location projections )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:privateCodes or self::netex:Name or self::netex:Location or self::netex:projections] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimingPointInJourneyPattern">
      <sch:assert id="XSD.timingPointInJourneyPattern.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:TimingPointRef or self::netex:OnwardTimingLinkRef or self::netex:IsWaitPoint)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:TimingPointRef or self::netex:OnwardTimingLinkRef or self::netex:IsWaitPoint)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.timingPointInJourneyPattern.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.timingPointInJourneyPattern.min.TimingPointRef" diagnostics="opl.min" test="exists(netex:TimingPointRef)"><sch:name/> mist het verplichte element TimingPointRef</sch:assert>
      <sch:assert id="XSD.timingPointInJourneyPattern.max.TimingPointRef" diagnostics="opl.max" test="count(netex:TimingPointRef) &lt;= 1"><sch:name/> bevat element TimingPointRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.timingPointInJourneyPattern.max.OnwardTimingLinkRef" diagnostics="opl.max" test="count(netex:OnwardTimingLinkRef) &lt;= 1"><sch:name/> bevat element OnwardTimingLinkRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.timingPointInJourneyPattern.max.IsWaitPoint" diagnostics="opl.max" test="count(netex:IsWaitPoint) &lt;= 1"><sch:name/> bevat element IsWaitPoint vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.timingPointInJourneyPattern.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:TimingPointRef or self::netex:OnwardTimingLinkRef or self::netex:IsWaitPoint] return concat(local-name($c), ' '), ''), '^(?:TimingPointRef (?:OnwardTimingLinkRef )?(?:IsWaitPoint )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:TimingPointRef or self::netex:OnwardTimingLinkRef or self::netex:IsWaitPoint] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TimingPointRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ToDate">
      <sch:assert id="XSD.dateTime.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ToJourneyRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TotalCapacity">
      <sch:assert id="XSD.nonNegativeInteger.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TramSubmode">
      <sch:assert id="XSD.TramSubmodeEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TransportAdministrativeZone">
      <sch:assert id="XSD.transportAdministrativeZone.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:ShortName or self::netex:Description)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:ShortName or self::netex:Description)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.transportAdministrativeZone.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.transportAdministrativeZone.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.transportAdministrativeZone.min.ShortName" diagnostics="opl.min" test="exists(netex:ShortName)"><sch:name/> mist het verplichte element ShortName</sch:assert>
      <sch:assert id="XSD.transportAdministrativeZone.max.ShortName" diagnostics="opl.max" test="count(netex:ShortName) &lt;= 1"><sch:name/> bevat element ShortName vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.transportAdministrativeZone.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.transportAdministrativeZone.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:Description] return concat(local-name($c), ' '), ''), '^(?:(?:Name )?ShortName (?:Description )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:ShortName or self::netex:Description] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TransportMode">
      <sch:assert id="XSD.TransportmodeEnum.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TransportSubmode">
      <sch:assert id="XSD.PtSubmodeChoice.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:BusSubmode or self::netex:CoachSubmode or self::netex:MetroSubmode or self::netex:TramSubmode or self::netex:RailSubmode or self::netex:WaterSubmode)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:BusSubmode or self::netex:CoachSubmode or self::netex:MetroSubmode or self::netex:TramSubmode or self::netex:RailSubmode or self::netex:WaterSubmode)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.PtSubmodeChoice.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.PtSubmodeChoice.max.BusSubmode" diagnostics="opl.max" test="count(netex:BusSubmode) &lt;= 1"><sch:name/> bevat element BusSubmode vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.PtSubmodeChoice.max.CoachSubmode" diagnostics="opl.max" test="count(netex:CoachSubmode) &lt;= 1"><sch:name/> bevat element CoachSubmode vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.PtSubmodeChoice.max.MetroSubmode" diagnostics="opl.max" test="count(netex:MetroSubmode) &lt;= 1"><sch:name/> bevat element MetroSubmode vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.PtSubmodeChoice.max.TramSubmode" diagnostics="opl.max" test="count(netex:TramSubmode) &lt;= 1"><sch:name/> bevat element TramSubmode vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.PtSubmodeChoice.max.RailSubmode" diagnostics="opl.max" test="count(netex:RailSubmode) &lt;= 1"><sch:name/> bevat element RailSubmode vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.PtSubmodeChoice.max.WaterSubmode" diagnostics="opl.max" test="count(netex:WaterSubmode) &lt;= 1"><sch:name/> bevat element WaterSubmode vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.PtSubmodeChoice.keuze.min" diagnostics="opl.keuze.min" test="exists(netex:BusSubmode | netex:CoachSubmode | netex:MetroSubmode | netex:TramSubmode | netex:RailSubmode | netex:WaterSubmode)"><sch:name/> moet een van de volgende elementen bevatten: BusSubmode | CoachSubmode | MetroSubmode | TramSubmode | RailSubmode | WaterSubmode</sch:assert>
      <sch:assert id="XSD.PtSubmodeChoice.keuze.max" diagnostics="opl.keuze.max" test="((if (netex:BusSubmode) then 1 else 0) + (if (netex:CoachSubmode) then 1 else 0) + (if (netex:MetroSubmode) then 1 else 0) + (if (netex:TramSubmode) then 1 else 0) + (if (netex:RailSubmode) then 1 else 0) + (if (netex:WaterSubmode) then 1 else 0)) &lt;= 1"><sch:name/> mag maar een van de volgende alternatieven bevatten: BusSubmode | CoachSubmode | MetroSubmode | TramSubmode | RailSubmode | WaterSubmode</sch:assert>
      <sch:assert id="XSD.PtSubmodeChoice.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:BusSubmode or self::netex:CoachSubmode or self::netex:MetroSubmode or self::netex:TramSubmode or self::netex:RailSubmode or self::netex:WaterSubmode] return concat(local-name($c), ' '), ''), '^(?:(?:BusSubmode |CoachSubmode |MetroSubmode |TramSubmode |RailSubmode |WaterSubmode ))$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:BusSubmode or self::netex:CoachSubmode or self::netex:MetroSubmode or self::netex:TramSubmode or self::netex:RailSubmode or self::netex:WaterSubmode] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfActivation">
      <sch:assert id="XSD.typeOfActivation.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:Description)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:Description)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.typeOfActivation.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.typeOfActivation.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.typeOfActivation.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.typeOfActivation.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.typeOfActivation.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:Description] return concat(local-name($c), ' '), ''), '^(?:Name (?:Description )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:Description] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfActivationRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfEntity">
      <sch:assert id="XSD.displayTextLength.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:Description)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:Description)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.displayTextLength.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.displayTextLength.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.displayTextLength.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.displayTextLength.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.displayTextLength.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:Description] return concat(local-name($c), ' '), ''), '^(?:Name (?:Description )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:Description] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfEquipment">
      <sch:assert id="XSD.typeOfEquipment.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:Description)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:Description)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.typeOfEquipment.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.typeOfEquipment.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.typeOfEquipment.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.typeOfEquipment.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.typeOfEquipment.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:Description] return concat(local-name($c), ' '), ''), '^(?:Name (?:Description )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:Description] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfFrame">
      <sch:assert id="XSD.typeOfFrame.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:Description)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:Description)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.typeOfFrame.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.typeOfFrame.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.typeOfFrame.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.typeOfFrame.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.typeOfFrame.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:Description] return concat(local-name($c), ' '), ''), '^(?:Name (?:Description )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:Description] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfProductCategory">
      <sch:assert id="XSD.typeOfProductCategory.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:Description or self::netex:Image or self::netex:Url or self::netex:Presentation)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:Description or self::netex:Image or self::netex:Url or self::netex:Presentation)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.typeOfProductCategory.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.typeOfProductCategory.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.typeOfProductCategory.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.typeOfProductCategory.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.typeOfProductCategory.max.Image" diagnostics="opl.max" test="count(netex:Image) &lt;= 1"><sch:name/> bevat element Image vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.typeOfProductCategory.max.Url" diagnostics="opl.max" test="count(netex:Url) &lt;= 1"><sch:name/> bevat element Url vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.typeOfProductCategory.max.Presentation" diagnostics="opl.max" test="count(netex:Presentation) &lt;= 1"><sch:name/> bevat element Presentation vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.typeOfProductCategory.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:Description or self::netex:Image or self::netex:Url or self::netex:Presentation] return concat(local-name($c), ' '), ''), '^(?:Name (?:Description )?(?:Image )?(?:Url )?(?:Presentation )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:Description or self::netex:Image or self::netex:Url or self::netex:Presentation] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfProductCategoryRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfResponsibilityRole">
      <sch:assert id="XSD.typeOfResponsibilityRole.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:Description)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:Description)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.typeOfResponsibilityRole.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.typeOfResponsibilityRole.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.typeOfResponsibilityRole.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.typeOfResponsibilityRole.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.typeOfResponsibilityRole.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:Description] return concat(local-name($c), ' '), ''), '^(?:Name (?:Description )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:Description] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfResponsibilityRoleRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfService">
      <sch:assert id="XSD.typeOfService.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Name or self::netex:Description)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Name or self::netex:Description)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.typeOfService.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.typeOfService.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.typeOfService.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.typeOfService.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.typeOfService.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Name or self::netex:Description] return concat(local-name($c), ' '), ''), '^(?:Name (?:Description )?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Name or self::netex:Description] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:TypeOfServiceRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Url">
      <sch:assert id="XSD.websiteURI.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ValidDayBits">
      <sch:assert id="XSD.ValidDayBits.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Value">
      <sch:assert id="XSD.normalizedString.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ValueSet">
      <sch:assert id="XSD.valueSet.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Description or self::netex:values)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Description or self::netex:values)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.valueSet.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.valueSet.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.valueSet.min.values" diagnostics="opl.min" test="exists(netex:values)"><sch:name/> mist het verplichte element values</sch:assert>
      <sch:assert id="XSD.valueSet.max.values" diagnostics="opl.max" test="count(netex:values) &lt;= 1"><sch:name/> bevat element values vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.valueSet.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Description or self::netex:values] return concat(local-name($c), ' '), ''), '^(?:(?:Description )?values )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Description or self::netex:values] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Vehicle">
      <sch:assert id="XSD.vehicle.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:ValidBetween or self::netex:privateCodes or self::netex:RegistrationNumber or self::netex:OperationalNumber or self::netex:OperatorRef or self::netex:VehicleTypeRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:ValidBetween or self::netex:privateCodes or self::netex:RegistrationNumber or self::netex:OperationalNumber or self::netex:OperatorRef or self::netex:VehicleTypeRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.vehicle.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.vehicle.min.ValidBetween" diagnostics="opl.min" test="exists(netex:ValidBetween)"><sch:name/> mist het verplichte element ValidBetween</sch:assert>
      <sch:assert id="XSD.vehicle.max.ValidBetween" diagnostics="opl.max" test="count(netex:ValidBetween) &lt;= 1"><sch:name/> bevat element ValidBetween vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicle.max.privateCodes" diagnostics="opl.max" test="count(netex:privateCodes) &lt;= 1"><sch:name/> bevat element privateCodes vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicle.max.RegistrationNumber" diagnostics="opl.max" test="count(netex:RegistrationNumber) &lt;= 1"><sch:name/> bevat element RegistrationNumber vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicle.min.OperationalNumber" diagnostics="opl.min" test="exists(netex:OperationalNumber)"><sch:name/> mist het verplichte element OperationalNumber</sch:assert>
      <sch:assert id="XSD.vehicle.max.OperationalNumber" diagnostics="opl.max" test="count(netex:OperationalNumber) &lt;= 1"><sch:name/> bevat element OperationalNumber vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicle.max.OperatorRef" diagnostics="opl.max" test="count(netex:OperatorRef) &lt;= 1"><sch:name/> bevat element OperatorRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicle.min.VehicleTypeRef" diagnostics="opl.min" test="exists(netex:VehicleTypeRef)"><sch:name/> mist het verplichte element VehicleTypeRef</sch:assert>
      <sch:assert id="XSD.vehicle.max.VehicleTypeRef" diagnostics="opl.max" test="count(netex:VehicleTypeRef) &lt;= 1"><sch:name/> bevat element VehicleTypeRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicle.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:ValidBetween or self::netex:privateCodes or self::netex:RegistrationNumber or self::netex:OperationalNumber or self::netex:OperatorRef or self::netex:VehicleTypeRef] return concat(local-name($c), ' '), ''), '^(?:ValidBetween (?:privateCodes )?(?:RegistrationNumber )?OperationalNumber (?:OperatorRef )?VehicleTypeRef )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:ValidBetween or self::netex:privateCodes or self::netex:RegistrationNumber or self::netex:OperationalNumber or self::netex:OperatorRef or self::netex:VehicleTypeRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:VehicleAccessFacilityList">
      <sch:assert id="XSD.VehicleAccessFacilityList.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:VehicleMode">
      <sch:assert id="XSD.TransportmodeEnum.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:VehicleScheduleFrame">
      <sch:assert id="XSD.vehicleScheduleFrame.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:TypeOfFrameRef or self::netex:blocks)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:TypeOfFrameRef or self::netex:blocks)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.vehicleScheduleFrame.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.vehicleScheduleFrame.min.TypeOfFrameRef" diagnostics="opl.min" test="exists(netex:TypeOfFrameRef)"><sch:name/> mist het verplichte element TypeOfFrameRef</sch:assert>
      <sch:assert id="XSD.vehicleScheduleFrame.max.TypeOfFrameRef" diagnostics="opl.max" test="count(netex:TypeOfFrameRef) &lt;= 1"><sch:name/> bevat element TypeOfFrameRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleScheduleFrame.min.blocks" diagnostics="opl.min" test="exists(netex:blocks)"><sch:name/> mist het verplichte element blocks</sch:assert>
      <sch:assert id="XSD.vehicleScheduleFrame.max.blocks" diagnostics="opl.max" test="count(netex:blocks) &lt;= 1"><sch:name/> bevat element blocks vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleScheduleFrame.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:TypeOfFrameRef or self::netex:blocks] return concat(local-name($c), ' '), ''), '^(?:TypeOfFrameRef blocks )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:TypeOfFrameRef or self::netex:blocks] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:VehicleType">
      <sch:assert id="XSD.vehicleType.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:privateCodes or self::netex:Extensions or self::netex:BrandingRef or self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:EuroClass or self::netex:ReversingDirection or self::netex:SelfPropelled or self::netex:PropulsionType or self::netex:FuelType or self::netex:MaximumRange or self::netex:MaximumVelocity or self::netex:TransportMode or self::netex:capacities or self::netex:LowFloor or self::netex:HasLiftOrRamp or self::netex:HasHoist or self::netex:BoardingHeight or self::netex:GapToPlatform or self::netex:Length or self::netex:Width or self::netex:Height or self::netex:Weight or self::netex:FirstAxleHeight or self::netex:facilities)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:privateCodes or self::netex:Extensions or self::netex:BrandingRef or self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:EuroClass or self::netex:ReversingDirection or self::netex:SelfPropelled or self::netex:PropulsionType or self::netex:FuelType or self::netex:MaximumRange or self::netex:MaximumVelocity or self::netex:TransportMode or self::netex:capacities or self::netex:LowFloor or self::netex:HasLiftOrRamp or self::netex:HasHoist or self::netex:BoardingHeight or self::netex:GapToPlatform or self::netex:Length or self::netex:Width or self::netex:Height or self::netex:Weight or self::netex:FirstAxleHeight or self::netex:facilities)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.vehicleType.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.vehicleType.max.privateCodes" diagnostics="opl.max" test="count(netex:privateCodes) &lt;= 1"><sch:name/> bevat element privateCodes vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.max.Extensions" diagnostics="opl.max" test="count(netex:Extensions) &lt;= 1"><sch:name/> bevat element Extensions vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.max.BrandingRef" diagnostics="opl.max" test="count(netex:BrandingRef) &lt;= 1"><sch:name/> bevat element BrandingRef vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.vehicleType.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.max.ShortName" diagnostics="opl.max" test="count(netex:ShortName) &lt;= 1"><sch:name/> bevat element ShortName vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.min.Description" diagnostics="opl.min" test="exists(netex:Description)"><sch:name/> mist het verplichte element Description</sch:assert>
      <sch:assert id="XSD.vehicleType.max.Description" diagnostics="opl.max" test="count(netex:Description) &lt;= 1"><sch:name/> bevat element Description vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.max.EuroClass" diagnostics="opl.max" test="count(netex:EuroClass) &lt;= 1"><sch:name/> bevat element EuroClass vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.max.ReversingDirection" diagnostics="opl.max" test="count(netex:ReversingDirection) &lt;= 1"><sch:name/> bevat element ReversingDirection vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.max.SelfPropelled" diagnostics="opl.max" test="count(netex:SelfPropelled) &lt;= 1"><sch:name/> bevat element SelfPropelled vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.max.PropulsionType" diagnostics="opl.max" test="count(netex:PropulsionType) &lt;= 1"><sch:name/> bevat element PropulsionType vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.min.FuelType" diagnostics="opl.min" test="exists(netex:FuelType)"><sch:name/> mist het verplichte element FuelType</sch:assert>
      <sch:assert id="XSD.vehicleType.max.FuelType" diagnostics="opl.max" test="count(netex:FuelType) &lt;= 1"><sch:name/> bevat element FuelType vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.max.MaximumRange" diagnostics="opl.max" test="count(netex:MaximumRange) &lt;= 1"><sch:name/> bevat element MaximumRange vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.max.MaximumVelocity" diagnostics="opl.max" test="count(netex:MaximumVelocity) &lt;= 1"><sch:name/> bevat element MaximumVelocity vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.min.TransportMode" diagnostics="opl.min" test="exists(netex:TransportMode)"><sch:name/> mist het verplichte element TransportMode</sch:assert>
      <sch:assert id="XSD.vehicleType.max.TransportMode" diagnostics="opl.max" test="count(netex:TransportMode) &lt;= 1"><sch:name/> bevat element TransportMode vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.max.capacities" diagnostics="opl.max" test="count(netex:capacities) &lt;= 1"><sch:name/> bevat element capacities vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.min.LowFloor" diagnostics="opl.min" test="exists(netex:LowFloor)"><sch:name/> mist het verplichte element LowFloor</sch:assert>
      <sch:assert id="XSD.vehicleType.max.LowFloor" diagnostics="opl.max" test="count(netex:LowFloor) &lt;= 1"><sch:name/> bevat element LowFloor vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.min.HasLiftOrRamp" diagnostics="opl.min" test="exists(netex:HasLiftOrRamp)"><sch:name/> mist het verplichte element HasLiftOrRamp</sch:assert>
      <sch:assert id="XSD.vehicleType.max.HasLiftOrRamp" diagnostics="opl.max" test="count(netex:HasLiftOrRamp) &lt;= 1"><sch:name/> bevat element HasLiftOrRamp vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.max.HasHoist" diagnostics="opl.max" test="count(netex:HasHoist) &lt;= 1"><sch:name/> bevat element HasHoist vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.max.BoardingHeight" diagnostics="opl.max" test="count(netex:BoardingHeight) &lt;= 1"><sch:name/> bevat element BoardingHeight vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.max.GapToPlatform" diagnostics="opl.max" test="count(netex:GapToPlatform) &lt;= 1"><sch:name/> bevat element GapToPlatform vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.min.Length" diagnostics="opl.min" test="exists(netex:Length)"><sch:name/> mist het verplichte element Length</sch:assert>
      <sch:assert id="XSD.vehicleType.max.Length" diagnostics="opl.max" test="count(netex:Length) &lt;= 1"><sch:name/> bevat element Length vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.max.Width" diagnostics="opl.max" test="count(netex:Width) &lt;= 1"><sch:name/> bevat element Width vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.max.Height" diagnostics="opl.max" test="count(netex:Height) &lt;= 1"><sch:name/> bevat element Height vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.max.Weight" diagnostics="opl.max" test="count(netex:Weight) &lt;= 1"><sch:name/> bevat element Weight vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.max.FirstAxleHeight" diagnostics="opl.max" test="count(netex:FirstAxleHeight) &lt;= 1"><sch:name/> bevat element FirstAxleHeight vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.min.facilities" diagnostics="opl.min" test="exists(netex:facilities)"><sch:name/> mist het verplichte element facilities</sch:assert>
      <sch:assert id="XSD.vehicleType.max.facilities" diagnostics="opl.max" test="count(netex:facilities) &lt;= 1"><sch:name/> bevat element facilities vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.vehicleType.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:privateCodes or self::netex:Extensions or self::netex:BrandingRef or self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:EuroClass or self::netex:ReversingDirection or self::netex:SelfPropelled or self::netex:PropulsionType or self::netex:FuelType or self::netex:MaximumRange or self::netex:MaximumVelocity or self::netex:TransportMode or self::netex:capacities or self::netex:LowFloor or self::netex:HasLiftOrRamp or self::netex:HasHoist or self::netex:BoardingHeight or self::netex:GapToPlatform or self::netex:Length or self::netex:Width or self::netex:Height or self::netex:Weight or self::netex:FirstAxleHeight or self::netex:facilities] return concat(local-name($c), ' '), ''), '^(?:(?:privateCodes )?(?:Extensions )?(?:BrandingRef )?Name (?:ShortName )?Description (?:EuroClass )?(?:ReversingDirection )?(?:SelfPropelled )?(?:PropulsionType )?FuelType (?:MaximumRange )?(?:MaximumVelocity )?TransportMode (?:capacities )?LowFloor HasLiftOrRamp (?:HasHoist )?(?:BoardingHeight )?(?:GapToPlatform )?Length (?:Width )?(?:Height )?(?:Weight )?(?:FirstAxleHeight )?facilities )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:privateCodes or self::netex:Extensions or self::netex:BrandingRef or self::netex:Name or self::netex:ShortName or self::netex:Description or self::netex:EuroClass or self::netex:ReversingDirection or self::netex:SelfPropelled or self::netex:PropulsionType or self::netex:FuelType or self::netex:MaximumRange or self::netex:MaximumVelocity or self::netex:TransportMode or self::netex:capacities or self::netex:LowFloor or self::netex:HasLiftOrRamp or self::netex:HasHoist or self::netex:BoardingHeight or self::netex:GapToPlatform or self::netex:Length or self::netex:Width or self::netex:Height or self::netex:Weight or self::netex:FirstAxleHeight or self::netex:facilities] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:VehicleTypeRef">
      <sch:assert id="XSD.VersionOfObjectRefStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*)"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.VersionOfObjectRefStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in * return concat(local-name($c), ' '), ''), '^(?:)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in * return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Via">
      <sch:assert id="XSD.via.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Extensions or self::netex:Name)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Extensions or self::netex:Name)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.via.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.via.max.Extensions" diagnostics="opl.max" test="count(netex:Extensions) &lt;= 1"><sch:name/> bevat element Extensions vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.via.min.Name" diagnostics="opl.min" test="exists(netex:Name)"><sch:name/> mist het verplichte element Name</sch:assert>
      <sch:assert id="XSD.via.max.Name" diagnostics="opl.max" test="count(netex:Name) &lt;= 1"><sch:name/> bevat element Name vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.via.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Extensions or self::netex:Name] return concat(local-name($c), ' '), ''), '^(?:(?:Extensions )?Name )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Extensions or self::netex:Name] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ViaOrder">
      <sch:assert id="XSD.nonNegativeInteger.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:WaitTime">
      <sch:assert id="XSD.duration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:WaterSubmode">
      <sch:assert id="XSD.WaterSubmodeEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:WeeksOfMonth">
      <sch:assert id="XSD.WeeksOfMonthListOfEnumerations.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Weight">
      <sch:assert id="XSD.WeightType.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:WheelchairAccess">
      <sch:assert id="XSD.LimitationStatusEnumeration.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:WheelchairPlaceCapacity">
      <sch:assert id="XSD.nonNegativeInteger.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Width">
      <sch:assert id="XSD.LengthType.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:Xmlns">
      <sch:assert id="XSD.ObjectIdType.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:XmlnsUrl">
      <sch:assert id="XSD.anyURI.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:ZoneContainingStops">
      <sch:assert id="XSD.boolean.leeg" diagnostics="opl.leeg" test="empty(*)"><sch:name/> mag geen onderliggende elementen bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:activationPoints">
      <sch:assert id="XSD.activationPoints.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:ActivationPoint)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:ActivationPoint)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.activationPoints.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.activationPoints.min.ActivationPoint" diagnostics="opl.min" test="exists(netex:ActivationPoint)"><sch:name/> mist het verplichte element ActivationPoint</sch:assert>
      <sch:assert id="XSD.activationPoints.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:ActivationPoint] return concat(local-name($c), ' '), ''), '^(?:(?:ActivationPoint )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:ActivationPoint] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:areas">
      <sch:assert id="XSD.areas.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:FlexibleArea or self::netex:HailAndRideArea)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:FlexibleArea or self::netex:HailAndRideArea)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.areas.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.areas.max.FlexibleArea" diagnostics="opl.max" test="count(netex:FlexibleArea) &lt;= 1"><sch:name/> bevat element FlexibleArea vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.areas.max.HailAndRideArea" diagnostics="opl.max" test="count(netex:HailAndRideArea) &lt;= 1"><sch:name/> bevat element HailAndRideArea vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.areas.keuze.max" diagnostics="opl.keuze.max" test="((if (netex:FlexibleArea) then 1 else 0) + (if (netex:HailAndRideArea) then 1 else 0)) &lt;= 1"><sch:name/> mag maar een van de volgende alternatieven bevatten: FlexibleArea | HailAndRideArea</sch:assert>
      <sch:assert id="XSD.areas.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:FlexibleArea or self::netex:HailAndRideArea] return concat(local-name($c), ' '), ''), '^(?:(?:(?:FlexibleArea |HailAndRideArea ))?)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:FlexibleArea or self::netex:HailAndRideArea] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:blocks">
      <sch:assert id="XSD.blocks.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Block)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Block)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.blocks.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.blocks.min.Block" diagnostics="opl.min" test="exists(netex:Block)"><sch:name/> mist het verplichte element Block</sch:assert>
      <sch:assert id="XSD.blocks.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Block] return concat(local-name($c), ' '), ''), '^(?:(?:Block )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Block] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:capacities">
      <sch:assert id="XSD.passengerCapacities_RelStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:PassengerCapacityRef or self::netex:PassengerCapacity)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:PassengerCapacityRef or self::netex:PassengerCapacity)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.passengerCapacities_RelStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.passengerCapacities_RelStructure.keuze.min" diagnostics="opl.keuze.min" test="exists(netex:PassengerCapacityRef | netex:PassengerCapacity)"><sch:name/> moet een van de volgende elementen bevatten: PassengerCapacityRef | PassengerCapacity</sch:assert>
      <sch:assert id="XSD.passengerCapacities_RelStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:PassengerCapacityRef or self::netex:PassengerCapacity] return concat(local-name($c), ' '), ''), '^(?:(?:(?:PassengerCapacityRef |PassengerCapacity ))+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:PassengerCapacityRef or self::netex:PassengerCapacity] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:codespaces">
      <sch:assert id="XSD.codespaces.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Codespace)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Codespace)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.codespaces.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.codespaces.min.Codespace" diagnostics="opl.min" test="exists(netex:Codespace)"><sch:name/> mist het verplichte element Codespace</sch:assert>
      <sch:assert id="XSD.codespaces.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Codespace] return concat(local-name($c), ' '), ''), '^(?:(?:Codespace )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Codespace] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:contentValidityConditions">
      <sch:assert id="XSD.contentValidityConditions.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:AvailabilityCondition)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:AvailabilityCondition)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.contentValidityConditions.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.contentValidityConditions.min.AvailabilityCondition" diagnostics="opl.min" test="exists(netex:AvailabilityCondition)"><sch:name/> mist het verplichte element AvailabilityCondition</sch:assert>
      <sch:assert id="XSD.contentValidityConditions.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:AvailabilityCondition] return concat(local-name($c), ' '), ''), '^(?:(?:AvailabilityCondition )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:AvailabilityCondition] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:dataObjects">
      <sch:assert id="XSD.dataObjects.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:CompositeFrame)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:CompositeFrame)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.dataObjects.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.dataObjects.min.CompositeFrame" diagnostics="opl.min" test="exists(netex:CompositeFrame)"><sch:name/> mist het verplichte element CompositeFrame</sch:assert>
      <sch:assert id="XSD.dataObjects.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:CompositeFrame] return concat(local-name($c), ' '), ''), '^(?:(?:CompositeFrame )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:CompositeFrame] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:dataSources">
      <sch:assert id="XSD.dataSources.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:DataSource)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:DataSource)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.dataSources.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.dataSources.min.DataSource" diagnostics="opl.min" test="exists(netex:DataSource)"><sch:name/> mist het verplichte element DataSource</sch:assert>
      <sch:assert id="XSD.dataSources.max.DataSource" diagnostics="opl.max" test="count(netex:DataSource) &lt;= 1"><sch:name/> bevat element DataSource vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.dataSources.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:DataSource] return concat(local-name($c), ' '), ''), '^(?:DataSource )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:DataSource] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:dayTypeAssignments">
      <sch:assert id="XSD.dayTypeAssignments.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:DayTypeAssignment)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:DayTypeAssignment)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.dayTypeAssignments.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.dayTypeAssignments.min.DayTypeAssignment" diagnostics="opl.min" test="exists(netex:DayTypeAssignment)"><sch:name/> mist het verplichte element DayTypeAssignment</sch:assert>
      <sch:assert id="XSD.dayTypeAssignments.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:DayTypeAssignment] return concat(local-name($c), ' '), ''), '^(?:(?:DayTypeAssignment )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:DayTypeAssignment] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:destinationDisplays">
      <sch:assert id="XSD.destinationDisplays.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:DestinationDisplay)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:DestinationDisplay)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.destinationDisplays.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.destinationDisplays.min.DestinationDisplay" diagnostics="opl.min" test="exists(netex:DestinationDisplay)"><sch:name/> mist het verplichte element DestinationDisplay</sch:assert>
      <sch:assert id="XSD.destinationDisplays.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:DestinationDisplay] return concat(local-name($c), ' '), ''), '^(?:(?:DestinationDisplay )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:DestinationDisplay] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:facilities">
      <sch:assert id="XSD.facilities.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:ServiceFacilitySet)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:ServiceFacilitySet)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.facilities.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.facilities.min.ServiceFacilitySet" diagnostics="opl.min" test="exists(netex:ServiceFacilitySet)"><sch:name/> mist het verplichte element ServiceFacilitySet</sch:assert>
      <sch:assert id="XSD.facilities.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:ServiceFacilitySet] return concat(local-name($c), ' '), ''), '^(?:(?:ServiceFacilitySet )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:ServiceFacilitySet] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:flexibleStopPlaces">
      <sch:assert id="XSD.flexibleStopPlaces.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:FlexibleStopPlace)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:FlexibleStopPlace)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.flexibleStopPlaces.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.flexibleStopPlaces.min.FlexibleStopPlace" diagnostics="opl.min" test="exists(netex:FlexibleStopPlace)"><sch:name/> mist het verplichte element FlexibleStopPlace</sch:assert>
      <sch:assert id="XSD.flexibleStopPlaces.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:FlexibleStopPlace] return concat(local-name($c), ' '), ''), '^(?:(?:FlexibleStopPlace )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:FlexibleStopPlace] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:frames">
      <sch:assert id="XSD.frames.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:GeneralFrame or self::netex:ResourceFrame or self::netex:InfrastructureFrame or self::netex:SiteFrame or self::netex:ServiceFrame or self::netex:TimetableFrame or self::netex:ServiceCalendarFrame or self::netex:VehicleScheduleFrame)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:GeneralFrame or self::netex:ResourceFrame or self::netex:InfrastructureFrame or self::netex:SiteFrame or self::netex:ServiceFrame or self::netex:TimetableFrame or self::netex:ServiceCalendarFrame or self::netex:VehicleScheduleFrame)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.frames.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.frames.keuze.min" diagnostics="opl.keuze.min" test="exists(netex:GeneralFrame | netex:ResourceFrame | netex:InfrastructureFrame | netex:SiteFrame | netex:ServiceFrame | netex:TimetableFrame | netex:ServiceCalendarFrame | netex:VehicleScheduleFrame)"><sch:name/> moet een van de volgende elementen bevatten: GeneralFrame | ResourceFrame</sch:assert>
      <sch:assert id="XSD.frames.keuze.max" diagnostics="opl.keuze.max" test="((if (netex:GeneralFrame) then 1 else 0) + (if (netex:ResourceFrame | netex:InfrastructureFrame | netex:SiteFrame | netex:ServiceFrame | netex:TimetableFrame | netex:ServiceCalendarFrame | netex:VehicleScheduleFrame) then 1 else 0)) &lt;= 1"><sch:name/> mag maar een van de volgende alternatieven bevatten: GeneralFrame | ResourceFrame</sch:assert>
      <sch:assert id="XSD.frames.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:GeneralFrame or self::netex:ResourceFrame or self::netex:InfrastructureFrame or self::netex:SiteFrame or self::netex:ServiceFrame or self::netex:TimetableFrame or self::netex:ServiceCalendarFrame or self::netex:VehicleScheduleFrame] return concat(local-name($c), ' '), ''), '^(?:(?:(?:GeneralFrame )+|(?:(?:ResourceFrame |InfrastructureFrame |SiteFrame |ServiceFrame |TimetableFrame |ServiceCalendarFrame |VehicleScheduleFrame ))+))$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:GeneralFrame or self::netex:ResourceFrame or self::netex:InfrastructureFrame or self::netex:SiteFrame or self::netex:ServiceFrame or self::netex:TimetableFrame or self::netex:ServiceCalendarFrame or self::netex:VehicleScheduleFrame] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:groupsOfLines">
      <sch:assert id="XSD.groupsOfLines.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:GroupOfLines)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:GroupOfLines)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.groupsOfLines.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.groupsOfLines.min.GroupOfLines" diagnostics="opl.min" test="exists(netex:GroupOfLines)"><sch:name/> mist het verplichte element GroupOfLines</sch:assert>
      <sch:assert id="XSD.groupsOfLines.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:GroupOfLines] return concat(local-name($c), ' '), ''), '^(?:(?:GroupOfLines )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:GroupOfLines] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:infoLinks">
      <sch:assert id="XSD.infoLinks.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:InfoLink)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:InfoLink)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.infoLinks.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.infoLinks.min.InfoLink" diagnostics="opl.min" test="exists(netex:InfoLink)"><sch:name/> mist het verplichte element InfoLink</sch:assert>
      <sch:assert id="XSD.infoLinks.max.InfoLink" diagnostics="opl.max" test="count(netex:InfoLink) &lt;= 1"><sch:name/> bevat element InfoLink vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.infoLinks.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:InfoLink] return concat(local-name($c), ' '), ''), '^(?:InfoLink )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:InfoLink] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:journeyInterchanges">
      <sch:assert id="XSD.journeyInterchanges.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:ServiceJourneyInterchange)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:ServiceJourneyInterchange)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.journeyInterchanges.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.journeyInterchanges.min.ServiceJourneyInterchange" diagnostics="opl.min" test="exists(netex:ServiceJourneyInterchange)"><sch:name/> mist het verplichte element ServiceJourneyInterchange</sch:assert>
      <sch:assert id="XSD.journeyInterchanges.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:ServiceJourneyInterchange] return concat(local-name($c), ' '), ''), '^(?:(?:ServiceJourneyInterchange )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:ServiceJourneyInterchange] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:journeyPatterns">
      <sch:assert id="XSD.journeyPatterns.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:ServiceJourneyPattern or self::netex:DeadRunJourneyPattern)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:ServiceJourneyPattern or self::netex:DeadRunJourneyPattern)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.journeyPatterns.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.journeyPatterns.min.ServiceJourneyPattern" diagnostics="opl.min" test="exists(netex:ServiceJourneyPattern)"><sch:name/> mist het verplichte element ServiceJourneyPattern</sch:assert>
      <sch:assert id="XSD.journeyPatterns.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:ServiceJourneyPattern or self::netex:DeadRunJourneyPattern] return concat(local-name($c), ' '), ''), '^(?:(?:ServiceJourneyPattern )+(?:DeadRunJourneyPattern )*)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:ServiceJourneyPattern or self::netex:DeadRunJourneyPattern] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:journeys">
      <sch:assert id="XSD.journeys.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:DeadRunRef or self::netex:ServiceJourneyRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:DeadRunRef or self::netex:ServiceJourneyRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.journeys.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.journeys.keuze.min" diagnostics="opl.keuze.min" test="exists(netex:DeadRunRef | netex:ServiceJourneyRef)"><sch:name/> moet een van de volgende elementen bevatten: DeadRunRef | ServiceJourneyRef</sch:assert>
      <sch:assert id="XSD.journeys.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:DeadRunRef or self::netex:ServiceJourneyRef] return concat(local-name($c), ' '), ''), '^(?:(?:(?:DeadRunRef |ServiceJourneyRef ))+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:DeadRunRef or self::netex:ServiceJourneyRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:keyList">
      <sch:assert id="XSD.KeyListStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:KeyValue)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:KeyValue)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.KeyListStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.KeyListStructure.min.KeyValue" diagnostics="opl.min" test="exists(netex:KeyValue)"><sch:name/> mist het verplichte element KeyValue</sch:assert>
      <sch:assert id="XSD.KeyListStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:KeyValue] return concat(local-name($c), ' '), ''), '^(?:(?:KeyValue )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:KeyValue] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:languages">
      <sch:assert id="XSD.languages.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:LanguageUsage)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:LanguageUsage)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.languages.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.languages.min.LanguageUsage" diagnostics="opl.min" test="exists(netex:LanguageUsage)"><sch:name/> mist het verplichte element LanguageUsage</sch:assert>
      <sch:assert id="XSD.languages.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:LanguageUsage] return concat(local-name($c), ' '), ''), '^(?:(?:LanguageUsage )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:LanguageUsage] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:layovers">
      <sch:assert id="XSD.layovers.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:JourneyLayover)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:JourneyLayover)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.layovers.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.layovers.min.JourneyLayover" diagnostics="opl.min" test="exists(netex:JourneyLayover)"><sch:name/> mist het verplichte element JourneyLayover</sch:assert>
      <sch:assert id="XSD.layovers.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:JourneyLayover] return concat(local-name($c), ' '), ''), '^(?:(?:JourneyLayover )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:JourneyLayover] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:limitations">
      <sch:assert id="XSD.limitationsStructure.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:AccessibilityLimitation)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:AccessibilityLimitation)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.limitationsStructure.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.limitationsStructure.min.AccessibilityLimitation" diagnostics="opl.min" test="exists(netex:AccessibilityLimitation)"><sch:name/> mist het verplichte element AccessibilityLimitation</sch:assert>
      <sch:assert id="XSD.limitationsStructure.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:AccessibilityLimitation] return concat(local-name($c), ' '), ''), '^(?:(?:AccessibilityLimitation )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:AccessibilityLimitation] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:lines">
      <sch:assert id="XSD.lines.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:noticeAssignments">
      <sch:assert id="XSD.noticeAssignments.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:NoticeAssignment)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:NoticeAssignment)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.noticeAssignments.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.noticeAssignments.min.NoticeAssignment" diagnostics="opl.min" test="exists(netex:NoticeAssignment)"><sch:name/> mist het verplichte element NoticeAssignment</sch:assert>
      <sch:assert id="XSD.noticeAssignments.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:NoticeAssignment] return concat(local-name($c), ' '), ''), '^(?:(?:NoticeAssignment )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:NoticeAssignment] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:notices">
      <sch:assert id="XSD.notices.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Notice)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Notice)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.notices.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.notices.min.Notice" diagnostics="opl.min" test="exists(netex:Notice)"><sch:name/> mist het verplichte element Notice</sch:assert>
      <sch:assert id="XSD.notices.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Notice] return concat(local-name($c), ' '), ''), '^(?:(?:Notice )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Notice] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:operationalContexts">
      <sch:assert id="XSD.operationalContexts.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:OperationalContext)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:OperationalContext)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.operationalContexts.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.operationalContexts.min.OperationalContext" diagnostics="opl.min" test="exists(netex:OperationalContext)"><sch:name/> mist het verplichte element OperationalContext</sch:assert>
      <sch:assert id="XSD.operationalContexts.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:OperationalContext] return concat(local-name($c), ' '), ''), '^(?:(?:OperationalContext )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:OperationalContext] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:organisations">
      <sch:assert id="XSD.organisations.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Authority or self::netex:Operator)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Authority or self::netex:Operator)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.organisations.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.organisations.keuze.min" diagnostics="opl.keuze.min" test="exists(netex:Authority | netex:Operator)"><sch:name/> moet een van de volgende elementen bevatten: Authority | Operator</sch:assert>
      <sch:assert id="XSD.organisations.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Authority or self::netex:Operator] return concat(local-name($c), ' '), ''), '^(?:(?:(?:Authority |Operator ))+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Authority or self::netex:Operator] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:passingThrough">
      <sch:assert id="XSD.passingThrough.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:PointOnLink)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:PointOnLink)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.passingThrough.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.passingThrough.min.PointOnLink" diagnostics="opl.min" test="exists(netex:PointOnLink)"><sch:name/> mist het verplichte element PointOnLink</sch:assert>
      <sch:assert id="XSD.passingThrough.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:PointOnLink] return concat(local-name($c), ' '), ''), '^(?:(?:PointOnLink )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:PointOnLink] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:privateCodes">
      <sch:assert id="XSD.privateCodes.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:PrivateCode)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:PrivateCode)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.privateCodes.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.privateCodes.min.PrivateCode" diagnostics="opl.min" test="exists(netex:PrivateCode)"><sch:name/> mist het verplichte element PrivateCode</sch:assert>
      <sch:assert id="XSD.privateCodes.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:PrivateCode] return concat(local-name($c), ' '), ''), '^(?:(?:PrivateCode )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:PrivateCode] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:projections">
      <sch:assert id="XSD.projections.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:PointProjection)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:PointProjection)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.projections.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.projections.max.PointProjection" diagnostics="opl.max" test="count(netex:PointProjection) &lt;= 1"><sch:name/> bevat element PointProjection vaker dan toegestaan (1x)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:properties">
      <sch:assert id="XSD.properties.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:PropertyOfDay)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:PropertyOfDay)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.properties.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.properties.min.PropertyOfDay" diagnostics="opl.min" test="exists(netex:PropertyOfDay)"><sch:name/> mist het verplichte element PropertyOfDay</sch:assert>
      <sch:assert id="XSD.properties.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:PropertyOfDay] return concat(local-name($c), ' '), ''), '^(?:(?:PropertyOfDay )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:PropertyOfDay] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:responsibilitySets">
      <sch:assert id="XSD.responsibilitySets.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:ResponsibilitySet)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:ResponsibilitySet)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.responsibilitySets.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.responsibilitySets.min.ResponsibilitySet" diagnostics="opl.min" test="exists(netex:ResponsibilitySet)"><sch:name/> mist het verplichte element ResponsibilitySet</sch:assert>
      <sch:assert id="XSD.responsibilitySets.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:ResponsibilitySet] return concat(local-name($c), ' '), ''), '^(?:(?:ResponsibilitySet )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:ResponsibilitySet] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:roles">
      <sch:assert id="XSD.roles.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:ResponsibilityRoleAssignment)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:ResponsibilityRoleAssignment)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.roles.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.roles.min.ResponsibilityRoleAssignment" diagnostics="opl.min" test="exists(netex:ResponsibilityRoleAssignment)"><sch:name/> mist het verplichte element ResponsibilityRoleAssignment</sch:assert>
      <sch:assert id="XSD.roles.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:ResponsibilityRoleAssignment] return concat(local-name($c), ' '), ''), '^(?:(?:ResponsibilityRoleAssignment )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:ResponsibilityRoleAssignment] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:routeLinks">
      <sch:assert id="XSD.routeLinks.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:RouteLink)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:RouteLink)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.routeLinks.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.routeLinks.min.RouteLink" diagnostics="opl.min" test="exists(netex:RouteLink)"><sch:name/> mist het verplichte element RouteLink</sch:assert>
      <sch:assert id="XSD.routeLinks.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:RouteLink] return concat(local-name($c), ' '), ''), '^(?:(?:RouteLink )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:RouteLink] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:routePoints">
      <sch:assert id="XSD.routePoints.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:RoutePoint)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:RoutePoint)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.routePoints.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.routePoints.min.RoutePoint" diagnostics="opl.min" test="exists(netex:RoutePoint)"><sch:name/> mist het verplichte element RoutePoint</sch:assert>
      <sch:assert id="XSD.routePoints.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:RoutePoint] return concat(local-name($c), ' '), ''), '^(?:(?:RoutePoint )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:RoutePoint] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:routes">
      <sch:assert id="XSD.routes.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Route or self::netex:FlexibleRoute)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Route or self::netex:FlexibleRoute)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.routes.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.routes.keuze.min" diagnostics="opl.keuze.min" test="exists(netex:Route | netex:FlexibleRoute)"><sch:name/> moet een van de volgende elementen bevatten: Route | FlexibleRoute</sch:assert>
      <sch:assert id="XSD.routes.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Route or self::netex:FlexibleRoute] return concat(local-name($c), ' '), ''), '^(?:(?:(?:Route |FlexibleRoute ))+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Route or self::netex:FlexibleRoute] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:scheduledStopPoints">
      <sch:assert id="XSD.scheduledStopPoints.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:ScheduledStopPoint)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:ScheduledStopPoint)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.scheduledStopPoints.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.scheduledStopPoints.min.ScheduledStopPoint" diagnostics="opl.min" test="exists(netex:ScheduledStopPoint)"><sch:name/> mist het verplichte element ScheduledStopPoint</sch:assert>
      <sch:assert id="XSD.scheduledStopPoints.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:ScheduledStopPoint] return concat(local-name($c), ' '), ''), '^(?:(?:ScheduledStopPoint )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:ScheduledStopPoint] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:stopAssignments">
      <sch:assert id="XSD.stopAssignments.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:PassengerStopAssignment or self::netex:FlexibleStopAssignment)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:PassengerStopAssignment or self::netex:FlexibleStopAssignment)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.stopAssignments.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.stopAssignments.keuze.min" diagnostics="opl.keuze.min" test="exists(netex:PassengerStopAssignment | netex:FlexibleStopAssignment)"><sch:name/> moet een van de volgende elementen bevatten: PassengerStopAssignment | FlexibleStopAssignment</sch:assert>
      <sch:assert id="XSD.stopAssignments.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:PassengerStopAssignment or self::netex:FlexibleStopAssignment] return concat(local-name($c), ' '), ''), '^(?:(?:(?:PassengerStopAssignment |FlexibleStopAssignment ))+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:PassengerStopAssignment or self::netex:FlexibleStopAssignment] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:tariffZones">
      <sch:assert id="XSD.tariffZones.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:TariffZoneRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:TariffZoneRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.tariffZones.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.tariffZones.min.TariffZoneRef" diagnostics="opl.min" test="exists(netex:TariffZoneRef)"><sch:name/> mist het verplichte element TariffZoneRef</sch:assert>
      <sch:assert id="XSD.tariffZones.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:TariffZoneRef] return concat(local-name($c), ' '), ''), '^(?:(?:TariffZoneRef )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:TariffZoneRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:timeDemandTypes">
      <sch:assert id="XSD.timeDemandTypes.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:TimeDemandType)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:TimeDemandType)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.timeDemandTypes.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.timeDemandTypes.min.TimeDemandType" diagnostics="opl.min" test="exists(netex:TimeDemandType)"><sch:name/> mist het verplichte element TimeDemandType</sch:assert>
      <sch:assert id="XSD.timeDemandTypes.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:TimeDemandType] return concat(local-name($c), ' '), ''), '^(?:(?:TimeDemandType )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:TimeDemandType] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:timingLinks">
      <sch:assert id="XSD.timingLinks.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:TimingLink)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:TimingLink)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.timingLinks.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.timingLinks.min.TimingLink" diagnostics="opl.min" test="exists(netex:TimingLink)"><sch:name/> mist het verplichte element TimingLink</sch:assert>
      <sch:assert id="XSD.timingLinks.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:TimingLink] return concat(local-name($c), ' '), ''), '^(?:(?:TimingLink )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:TimingLink] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:timingPoints">
      <sch:assert id="XSD.timingPoints.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:TimingPoint)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:TimingPoint)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.timingPoints.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.timingPoints.min.TimingPoint" diagnostics="opl.min" test="exists(netex:TimingPoint)"><sch:name/> mist het verplichte element TimingPoint</sch:assert>
      <sch:assert id="XSD.timingPoints.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:TimingPoint] return concat(local-name($c), ' '), ''), '^(?:(?:TimingPoint )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:TimingPoint] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:typesOfValue">
      <sch:assert id="XSD.typesOfValue.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Branding or self::netex:TypeOfProductCategory)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Branding or self::netex:TypeOfProductCategory)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.typesOfValue.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.typesOfValue.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Branding or self::netex:TypeOfProductCategory] return concat(local-name($c), ' '), ''), '^(?:(?:Branding )*(?:TypeOfProductCategory )*)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Branding or self::netex:TypeOfProductCategory] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:validityConditions">
      <sch:assert id="XSD.journeyValidityConditions.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:AvailabilityConditionRef)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:AvailabilityConditionRef)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.journeyValidityConditions.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.journeyValidityConditions.min.AvailabilityConditionRef" diagnostics="opl.min" test="exists(netex:AvailabilityConditionRef)"><sch:name/> mist het verplichte element AvailabilityConditionRef</sch:assert>
      <sch:assert id="XSD.journeyValidityConditions.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:AvailabilityConditionRef] return concat(local-name($c), ' '), ''), '^(?:(?:AvailabilityConditionRef )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:AvailabilityConditionRef] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:values">
      <sch:assert id="XSD.values.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:TypeOfFrame or self::netex:TypeOfActivation or self::netex:TypeOfEquipment or self::netex:TypeOfService or self::netex:TypeOfResponsibilityRole or self::netex:TypeOfEntity)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:TypeOfFrame or self::netex:TypeOfActivation or self::netex:TypeOfEquipment or self::netex:TypeOfService or self::netex:TypeOfResponsibilityRole or self::netex:TypeOfEntity)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.values.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.values.keuze.min" diagnostics="opl.keuze.min" test="exists(netex:TypeOfFrame | netex:TypeOfActivation | netex:TypeOfEquipment | netex:TypeOfService | netex:TypeOfResponsibilityRole | netex:TypeOfEntity)"><sch:name/> moet een van de volgende elementen bevatten: TypeOfFrame | TypeOfActivation | TypeOfEquipment | TypeOfService | TypeOfResponsibilityRole | TypeOfEntity</sch:assert>
      <sch:assert id="XSD.values.keuze.max" diagnostics="opl.keuze.max" test="((if (netex:TypeOfFrame) then 1 else 0) + (if (netex:TypeOfActivation) then 1 else 0) + (if (netex:TypeOfEquipment) then 1 else 0) + (if (netex:TypeOfService) then 1 else 0) + (if (netex:TypeOfResponsibilityRole) then 1 else 0) + (if (netex:TypeOfEntity) then 1 else 0)) &lt;= 1"><sch:name/> mag maar een van de volgende alternatieven bevatten: TypeOfFrame | TypeOfActivation | TypeOfEquipment | TypeOfService | TypeOfResponsibilityRole | TypeOfEntity</sch:assert>
      <sch:assert id="XSD.values.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:TypeOfFrame or self::netex:TypeOfActivation or self::netex:TypeOfEquipment or self::netex:TypeOfService or self::netex:TypeOfResponsibilityRole or self::netex:TypeOfEntity] return concat(local-name($c), ' '), ''), '^(?:(?:(?:TypeOfFrame )+|(?:TypeOfActivation )+|(?:TypeOfEquipment )+|(?:TypeOfService )+|(?:TypeOfResponsibilityRole )+|(?:TypeOfEntity )+))$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:TypeOfFrame or self::netex:TypeOfActivation or self::netex:TypeOfEquipment or self::netex:TypeOfService or self::netex:TypeOfResponsibilityRole or self::netex:TypeOfEntity] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:variants">
      <sch:assert id="XSD.variants.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:DestinationDisplayVariant)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:DestinationDisplayVariant)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.variants.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.variants.min.DestinationDisplayVariant" diagnostics="opl.min" test="count(netex:DestinationDisplayVariant) >= 4"><sch:name/> mist het verplichte element DestinationDisplayVariant</sch:assert>
      <sch:assert id="XSD.variants.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:DestinationDisplayVariant] return concat(local-name($c), ' '), ''), '^(?:(?:DestinationDisplayVariant ){4,})$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:DestinationDisplayVariant] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:vehicleJourneys">
      <sch:assert id="XSD.vehicleJourneys.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
    </sch:rule>
    <sch:rule context="netex:vehicleTypes">
      <sch:assert id="XSD.vehicleTypes.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:VehicleType)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:VehicleType)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.vehicleTypes.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.vehicleTypes.min.VehicleType" diagnostics="opl.min" test="exists(netex:VehicleType)"><sch:name/> mist het verplichte element VehicleType</sch:assert>
      <sch:assert id="XSD.vehicleTypes.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:VehicleType] return concat(local-name($c), ' '), ''), '^(?:(?:VehicleType )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:VehicleType] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:vehicles">
      <sch:assert id="XSD.vehicles.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:Vehicle)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:Vehicle)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.vehicles.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.vehicles.min.Vehicle" diagnostics="opl.min" test="exists(netex:Vehicle)"><sch:name/> mist het verplichte element Vehicle</sch:assert>
      <sch:assert id="XSD.vehicles.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:Vehicle] return concat(local-name($c), ' '), ''), '^(?:(?:Vehicle )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:Vehicle] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:waitTimes">
      <sch:assert id="XSD.waitTimes.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:JourneyWaitTime)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:JourneyWaitTime)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.waitTimes.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.waitTimes.min.JourneyWaitTime" diagnostics="opl.min" test="exists(netex:JourneyWaitTime)"><sch:name/> mist het verplichte element JourneyWaitTime</sch:assert>
      <sch:assert id="XSD.waitTimes.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:JourneyWaitTime] return concat(local-name($c), ' '), ''), '^(?:(?:JourneyWaitTime )+)$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:JourneyWaitTime] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
    <sch:rule context="netex:zones">
      <sch:assert id="XSD.zones.kind" role="INFO" diagnostics="opl.kind" test="empty(*[not(self::netex:TransportAdministrativeZone)])"><sch:name/> bevat een element dat niet in het NL-profiel zit; afnemers van het profiel negeren het: <sch:value-of select="string-join(distinct-values(*[not(self::netex:TransportAdministrativeZone)]/name()), ', ')"/></sch:assert>
      <sch:assert id="XSD.zones.tekst" diagnostics="opl.tekst" test="empty(text()[normalize-space()])"><sch:name/> mag geen tekst bevatten</sch:assert>
      <sch:assert id="XSD.zones.min.TransportAdministrativeZone" diagnostics="opl.min" test="exists(netex:TransportAdministrativeZone)"><sch:name/> mist het verplichte element TransportAdministrativeZone</sch:assert>
      <sch:assert id="XSD.zones.max.TransportAdministrativeZone" diagnostics="opl.max" test="count(netex:TransportAdministrativeZone) &lt;= 1"><sch:name/> bevat element TransportAdministrativeZone vaker dan toegestaan (1x)</sch:assert>
      <sch:assert id="XSD.zones.model" diagnostics="opl.model" test="matches(string-join(for $c in *[self::netex:TransportAdministrativeZone] return concat(local-name($c), ' '), ''), '^(?:TransportAdministrativeZone )$')">de elementen van <sch:name/> staan niet in de voorgeschreven volgorde of samenstelling (gevonden: <sch:value-of select="string-join(for $c in *[self::netex:TransportAdministrativeZone] return concat(local-name($c), ' '), '')"/>)</sch:assert>
    </sch:rule>
  </sch:pattern>
</sch:schema>
