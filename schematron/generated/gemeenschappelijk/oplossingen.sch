<?xml version="1.0" encoding="UTF-8"?>
<!-- GEGENEREERD door schematron/tools/xsd2sch.py: de oplossing per soort melding uit de NL XSD. -->
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" queryBinding="xslt2">
  <sch:diagnostics>
    <sch:diagnostic id="opl.kind">Geen actie nodig. Wil je een bestand dat precies het NL-profiel volgt, laat het element dan weg uit de export.</sch:diagnostic>
    <sch:diagnostic id="opl.model">Zet de elementen in de volgorde van het NL-profiel (zie de tabel van dit object in de specificatie) en controleer of er geen verplicht element ontbreekt of te vaak voorkomt.</sch:diagnostic>
    <sch:diagnostic id="opl.min">Voeg het genoemde element toe aan dit object, op de plek die het profiel voorschrijft.</sch:diagnostic>
    <sch:diagnostic id="opl.max">Laat van het genoemde element alleen het toegestane aantal staan.</sch:diagnostic>
    <sch:diagnostic id="opl.keuze.min">Voeg een van de genoemde elementen toe.</sch:diagnostic>
    <sch:diagnostic id="opl.keuze.max">Kies een van de genoemde alternatieven en verwijder de andere.</sch:diagnostic>
    <sch:diagnostic id="opl.leeg">Dit element mag alleen een waarde bevatten. Verwijder de onderliggende elementen.</sch:diagnostic>
    <sch:diagnostic id="opl.tekst">Verwijder de losse tekst. Dit element mag alleen onderliggende elementen bevatten.</sch:diagnostic>
    <sch:diagnostic id="opl.vast">Vul de genoemde vaste waarde in of laat het element leeg.</sch:diagnostic>
    <sch:diagnostic id="opl.waarde">Vul een waarde in die past bij het genoemde type of in de genoemde lijst staat. Let op hoofdletters en het formaat van datum, tijd en duur.</sch:diagnostic>
    <sch:diagnostic id="opl.attr">Verwijder het attribuut, of schrijf de naam zoals het profiel hem kent (let op hoofdletters).</sch:diagnostic>
    <sch:diagnostic id="opl.attr.verplicht">Voeg het genoemde attribuut toe aan dit element.</sch:diagnostic>
    <sch:diagnostic id="opl.attr.vast">Geef het attribuut de genoemde vaste waarde of laat het weg.</sch:diagnostic>
    <sch:diagnostic id="opl.attr.waarde">Geef het attribuut een waarde die past bij het genoemde type of in de genoemde lijst staat.</sch:diagnostic>
    <sch:diagnostic id="opl.uniek">Geef elk object een eigen combinatie van id en version, of verwijder de dubbele definitie.</sch:diagnostic>
    <sch:diagnostic id="opl.velden">Vul de genoemde sleutelvelden (meestal id en version) in bij dit object.</sch:diagnostic>
    <sch:diagnostic id="opl.keyref">Controleer de schrijfwijze van ref en version. Hoort het doel in dit bestand, neem dat object dan op. Hoort het in een centrale lijst (BISON, DOVA, CHB), gebruik dan precies het id uit die lijst.</sch:diagnostic>
    <sch:diagnostic id="opl.keyref.land">Zet NL: voor de ref.</sch:diagnostic>
    <sch:diagnostic id="opl.root">Lever een NeTEx-bestand met PublicationDelivery als hoofdelement.</sch:diagnostic>
  </sch:diagnostics>
</sch:schema>
