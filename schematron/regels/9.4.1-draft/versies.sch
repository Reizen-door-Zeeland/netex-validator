<?xml version="1.0" encoding="UTF-8"?>
<!-- Regels uit NeTEx-NL 9.4.1, paragraaf 5.2 en 5.3 (versies en verwijzingen). Variabelen en sleutels staan in _basis.sch, de oplossingen in _oplossingen.sch. -->
<sch:pattern id="NL941.versies" xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <sch:rule context="netex:CompositeFrame/netex:frames/netex:*">
    <sch:assert id="NL941.frameversie" diagnostics="NL941.frameversie" role="WARNING" test="@version = ../../@version"><sch:value-of select="name()"/> <sch:value-of select="@id"/> heeft versie '<sch:value-of select="@version"/>', maar het CompositeFrame heeft versie '<sch:value-of select="../../@version"/>'</sch:assert>
  </sch:rule>
</sch:pattern>
