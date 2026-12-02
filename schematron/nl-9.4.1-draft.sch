<?xml version="1.0" encoding="UTF-8"?>
<!-- GEGENEREERD door schematron/tools/xsd2sch.py: alle regels voor het NeTEx NL-profiel 9.4.1-draft.
     generated/ = afgeleid uit de NL XSD, regels/ = handgeschreven bedrijfsregels.
     In beide geldt gemeenschappelijk/ voor alle versies en bevat de versiemap wat alleen voor die versie geldt. -->
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" queryBinding="xslt2">
  <sch:title>NeTEx NL-profiel 9.4.1-draft</sch:title>
  <sch:ns prefix="netex" uri="http://www.netex.org.uk/netex"/>
  <sch:ns prefix="gml" uri="http://www.opengis.net/gml/3.2"/>
  <sch:ns prefix="xs" uri="http://www.w3.org/2001/XMLSchema"/>
  <!-- centrale objecten (BISON, DOVA, CHB): schematron/tools/fetch_central.py maakt dit bestand -->
  <sch:let name="centraal" value="doc('centraal/centraal.xml')"/>
  <xsl:key name="centraal_id" match="netex:*[@id]" use="@id"/>
  <sch:extends href="generated/gemeenschappelijk/sleutels.sch"/>
  <sch:extends href="generated/gemeenschappelijk/oplossingen.sch"/>
  <sch:extends href="regels/gemeenschappelijk/_basis.sch"/>
  <sch:extends href="regels/gemeenschappelijk/_oplossingen-flex.sch"/>
  <sch:extends href="regels/gemeenschappelijk/_oplossingen.sch"/>
  <sch:extends href="regels/9.4.1-draft/_oplossingen-cen-verouderd.sch"/>
  <sch:extends href="regels/9.4.1-draft/_oplossingen.sch"/>
  <!-- regels uit de NL XSD -->
  <sch:extends href="generated/gemeenschappelijk/structuur.sch"/>
  <sch:extends href="generated/9.4.1-draft/structuur.sch"/>
  <sch:extends href="generated/gemeenschappelijk/attributen.sch"/>
  <sch:extends href="generated/9.4.1-draft/attributen.sch"/>
  <sch:extends href="generated/gemeenschappelijk/waarden.sch"/>
  <sch:extends href="generated/9.4.1-draft/waarden.sch"/>
  <sch:extends href="generated/gemeenschappelijk/uniek.sch"/>
  <sch:extends href="generated/gemeenschappelijk/verwijzingen.sch"/>
  <!-- handgeschreven regels (bedrijfsregels) -->
  <sch:include href="regels/gemeenschappelijk/bestand.sch"/>
  <sch:include href="regels/gemeenschappelijk/bestemmingen.sch"/>
  <sch:include href="regels/gemeenschappelijk/flex-aanvullend.sch"/>
  <sch:include href="regels/gemeenschappelijk/flex-coordinaten.sch"/>
  <sch:include href="regels/gemeenschappelijk/flex-identificatie.sch"/>
  <sch:include href="regels/gemeenschappelijk/flex-levering.sch"/>
  <sch:include href="regels/gemeenschappelijk/flex-patronen.sch"/>
  <sch:include href="regels/gemeenschappelijk/flex-ritten.sch"/>
  <sch:include href="regels/gemeenschappelijk/flex-stamgegevens.sch"/>
  <sch:include href="regels/gemeenschappelijk/frames.sch"/>
  <sch:include href="regels/gemeenschappelijk/geldigheid.sch"/>
  <sch:include href="regels/gemeenschappelijk/haltes.sch"/>
  <sch:include href="regels/gemeenschappelijk/lijnen.sch"/>
  <sch:include href="regels/gemeenschappelijk/loket.sch"/>
  <sch:include href="regels/gemeenschappelijk/naamgeving.sch"/>
  <sch:include href="regels/gemeenschappelijk/ritten.sch"/>
  <sch:include href="regels/gemeenschappelijk/routes.sch"/>
  <sch:include href="regels/gemeenschappelijk/tijden.sch"/>
  <sch:include href="regels/gemeenschappelijk/voorgedefinieerd.sch"/>
  <sch:include href="regels/9.4.1-draft/cen-verouderd.sch"/>
  <sch:include href="regels/9.4.1-draft/flex-lijnparameters.sch"/>
  <sch:include href="regels/9.4.1-draft/versies.sch"/>
  <sch:include href="regels/9.4.1-draft/verwijzingen.sch"/>
</sch:schema>
