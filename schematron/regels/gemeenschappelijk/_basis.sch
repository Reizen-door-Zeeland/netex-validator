<?xml version="1.0" encoding="UTF-8"?>
<!--
  Variabelen en sleutels voor de handgeschreven regels in deze map. Geen zelfstandig schema: de ingang nl-<versie>.sch
  haalt dit bestand en de regelbestanden binnen.

  De handgeschreven regels zijn bedrijfsregels die niet uit de NL XSD volgen: wat een ontvanger van een levering verwacht
  boven op de structuur van het profiel. role = de standaard voor de ernst: ERROR keurt het bestand af, WARNING niet;
  validator.toml kan de ernst per regel wijzigen.

  Regels die voor alle profielversies gelden staan in regels/gemeenschappelijk/, regels voor één versie in regels/<versie>/.

  Niet in deze regels:
  - controles die eerdere leveringen of een register van leveranciers nodig hebben;
  - uniek id + versie en verwijzingen: die zitten al in generated/gemeenschappelijk/uniek.sch en verwijzingen.sch;
  - uniciteit per kalenderdag (LinePlanningNumber, UserStopCode): hier als eenvoudiger, strengere controle op het hele bestand;
  - de vergelijking van de inhoud van voorgedefinieerde waarden met de centrale lijsten.
-->
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" queryBinding="xslt2">
  <xsl:key name="el" match="netex:*[@id]" use="@id"/>
  <xsl:key name="ref" match="netex:*[@ref]" use="@ref"/>
  <xsl:key name="lpn" match="netex:Line" use="string((netex:privateCodes/netex:PrivateCode[@type = 'LinePlanningNumber'])[1])"/>
  <xsl:key name="destcode" match="netex:DestinationDisplay" use="string((netex:privateCodes/netex:PrivateCode[@type = 'DestinationCode'])[1])"/>
  <xsl:key name="usc" match="netex:ScheduledStopPoint" use="string((netex:privateCodes/netex:PrivateCode[@type = 'UserStopCode'])[1])"/>
  <xsl:key name="psa" match="netex:PassengerStopAssignment" use="netex:ScheduledStopPointRef/@ref"/>
  <xsl:key name="quay" match="netex:Quay" use="@id"/>
  <xsl:key name="codespace" match="netex:Codespace" use="@id"/>
  <xsl:key name="fsa" match="netex:FlexibleStopAssignment" use="netex:ScheduledStopPointRef/@ref"/>
  <xsl:key name="rit_lijn" match="netex:ServiceJourney | netex:TemplateServiceJourney" use="netex:LineRef/@ref"/>
  <sch:let name="bestand" value="tokenize(base-uri(/), '/')[last()]"/>
  <!-- een flexbestand: de regels FLEX.* gelden alleen dan -->
  <sch:let name="flex" value="exists(//netex:FlexibleServiceProperties | //netex:FlexibleStopPlace | //netex:FlexibleLine | //netex:TemplateServiceJourney)"/>
  <sch:let name="voertuigen" value="exists(//netex:TypeOfFrameRef[ends-with(@ref, ':NL_VEHICLES')])"/>
</sch:schema>
