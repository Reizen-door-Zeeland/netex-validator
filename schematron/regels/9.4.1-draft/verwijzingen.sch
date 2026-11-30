<?xml version="1.0" encoding="UTF-8"?>
<!-- Regels uit NeTEx-NL 9.4.1, paragraaf 5.2 en 5.3 (versies en verwijzingen). Variabelen en sleutels staan in _basis.sch, de oplossingen in _oplossingen.sch. -->
<sch:pattern id="NL941.verwijzingen" xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <sch:rule context="netex:*[@ref][not(self::netex:TypeOfFrameRef)][exists(key('el', @ref))]">
    <sch:assert id="NL941.intern.version" diagnostics="NL941.intern.version" role="WARNING" test="exists(@version)"><sch:value-of select="name()"/> verwijst naar <sch:value-of select="@ref"/> in dit bestand, maar heeft geen version</sch:assert>
    <sch:assert id="NL941.intern.versionRef" diagnostics="NL941.intern.versionRef" role="WARNING" test="empty(@versionRef)"><sch:value-of select="name()"/> verwijst naar <sch:value-of select="@ref"/> in dit bestand met versionRef; dat is alleen voor objecten buiten het bestand</sch:assert>
  </sch:rule>
  <sch:rule context="netex:*[@ref][not(self::netex:TypeOfFrameRef)][empty(key('el', @ref))][(exists(key('centraal_id', @ref, $centraal)) or matches(@ref, '^[A-Z]{2}:(CHB|BISON|DOVA):'))]">
    <sch:assert id="NL941.extern.version" diagnostics="NL941.extern.version" role="WARNING" test="empty(@version)"><sch:value-of select="name()"/> verwijst naar het externe object <sch:value-of select="@ref"/> met version; vanaf 9.4.1 hoort daar versionRef</sch:assert>
    <sch:assert id="NL941.extern.onbekend" diagnostics="NL941.extern.onbekend" role="WARNING" test="exists(@version) or not(matches(@ref, '^NL:(BISON|DOVA):')) or exists(key('centraal_id', @ref, $centraal))"><sch:value-of select="name()"/> verwijst naar <sch:value-of select="@ref"/>, maar dat object staat niet in de centrale lijsten van BISON en DOVA</sch:assert>
  </sch:rule>
</sch:pattern>
