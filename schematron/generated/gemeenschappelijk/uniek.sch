<?xml version="1.0" encoding="UTF-8"?>
<!-- GEGENEREERD door schematron/tools/xsd2sch.py uit de NL XSD's 9.3.0, 9.4.0, 9.4.1-draft: niet met de hand wijzigen.
     uniek: identiteit: sleutels (key, unique) komen maar een keer voor en zijn volledig.
     Bereik: alle versies (9.3.0, 9.4.0, 9.4.1-draft). Geen zelfstandig schema: gebruik schematron/nl-<versie>.sch. -->
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" queryBinding="xslt2">
  <sch:pattern id="XSD.unique.Codespace_UniqueId">
    <sch:rule context="netex:Codespace">
      <sch:assert id="XSD.unique.Codespace_UniqueId" diagnostics="opl.uniek" test="not(exists(@id)) or count(key('Codespace_UniqueId', string-join((string(@id)), '|'))) = 1">Codespace_UniqueId: <sch:name/> met (@id) = (<sch:value-of select="string-join((string(@id)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Codespace_AnyVersionedKey">
    <sch:rule context="netex:Codespace">
      <sch:assert id="XSD.key.Codespace_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id)) or count(key('Codespace_AnyVersionedKey', string-join((string(@id)), '|'))) = 1">Codespace_AnyVersionedKey: <sch:name/> met (@id) = (<sch:value-of select="string-join((string(@id)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Codespace_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id)">Codespace_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Codespace_AnyVersionedKey_Xmlns">
    <sch:rule context="netex:Codespace/netex:Xmlns">
      <sch:assert id="XSD.key.Codespace_AnyVersionedKey_Xmlns" diagnostics="opl.uniek" test="not(exists(.)) or count(key('Codespace_AnyVersionedKey_Xmlns', string-join((string(.)), '|'))) = 1">Codespace_AnyVersionedKey_Xmlns: <sch:name/> met (.) = (<sch:value-of select="string-join((string(.)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Codespace_AnyVersionedKey_Xmlns.velden" diagnostics="opl.velden" test="exists(.)">Codespace_AnyVersionedKey_Xmlns: <sch:name/> mist een sleutelveld (.)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.DataSource_UniqueBy_Id_Version">
    <sch:rule context="netex:DataSource">
      <sch:assert id="XSD.unique.DataSource_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DataSource_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">DataSource_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.DataSource_AnyVersionedKey">
    <sch:rule context="netex:DataSource">
      <sch:assert id="XSD.key.DataSource_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DataSource_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">DataSource_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.DataSource_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">DataSource_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.DataSource_AnyKey">
    <sch:rule context="netex:DataSource">
      <sch:assert id="XSD.key.DataSource_AnyKey" diagnostics="opl.uniek" test="not(exists(@id)) or count(key('DataSource_AnyKey', string-join((string(@id)), '|'))) = 1">DataSource_AnyKey: <sch:name/> met (@id) = (<sch:value-of select="string-join((string(@id)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.DataSource_AnyKey.velden" diagnostics="opl.velden" test="exists(@id)">DataSource_AnyKey: <sch:name/> mist een sleutelveld (@id)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Branding_UniqueBy_Id_Version">
    <sch:rule context="netex:Branding">
      <sch:assert id="XSD.unique.Branding_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Branding_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Branding_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Branding_AnyVersionedKey">
    <sch:rule context="netex:Branding">
      <sch:assert id="XSD.key.Branding_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Branding_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Branding_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Branding_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Branding_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ResponsibilityRole_UniqueBy_Id_Version">
    <sch:rule context="netex:ResponsibilityRole">
      <sch:assert id="XSD.unique.ResponsibilityRole_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ResponsibilityRole_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ResponsibilityRole_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ResponsibilityRole_AnyVersionedKey">
    <sch:rule context="netex:ResponsibilityRole">
      <sch:assert id="XSD.key.ResponsibilityRole_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ResponsibilityRole_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ResponsibilityRole_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ResponsibilityRole_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ResponsibilityRole_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ResponsibilitySet_UniqueBy_Id_Version">
    <sch:rule context="netex:ResponsibilitySet | netex:DelegatedResponsibilitySet">
      <sch:assert id="XSD.unique.ResponsibilitySet_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ResponsibilitySet_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ResponsibilitySet_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ResponsibilitySet_AnyVersionedKey">
    <sch:rule context="netex:ResponsibilitySet">
      <sch:assert id="XSD.key.ResponsibilitySet_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ResponsibilitySet_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ResponsibilitySet_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ResponsibilitySet_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ResponsibilitySet_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TypeOfResponsibilityRole_UniqueBy_Id_Version">
    <sch:rule context="netex:TypeOfResponsibilityRole">
      <sch:assert id="XSD.unique.TypeOfResponsibilityRole_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfResponsibilityRole_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfResponsibilityRole_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TypeOfResponsibilityRole_AnyVersionedKey">
    <sch:rule context="netex:TypeOfResponsibilityRole">
      <sch:assert id="XSD.key.TypeOfResponsibilityRole_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfResponsibilityRole_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfResponsibilityRole_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TypeOfResponsibilityRole_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TypeOfResponsibilityRole_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ResponsibilityRoleAssignment_UniqueBy_Id_Version">
    <sch:rule context="netex:ResponsibilityRoleAssignment">
      <sch:assert id="XSD.unique.ResponsibilityRoleAssignment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ResponsibilityRoleAssignment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ResponsibilityRoleAssignment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ResponsibilityRoleAssignment_AnyVersionedKey">
    <sch:rule context="netex:ResponsibilityRoleAssignment">
      <sch:assert id="XSD.key.ResponsibilityRoleAssignment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ResponsibilityRoleAssignment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ResponsibilityRoleAssignment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ResponsibilityRoleAssignment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ResponsibilityRoleAssignment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Entity_Entity_UniqueBy_Id_Version">
    <sch:rule context="netex:Entity_Entity">
      <sch:assert id="XSD.unique.Entity_Entity_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id)) or count(key('Entity_Entity_UniqueBy_Id_Version', string-join((string(@id)), '|'))) = 1">Entity_Entity_UniqueBy_Id_Version: <sch:name/> met (@id) = (<sch:value-of select="string-join((string(@id)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Entity_Entity_AnyVersionedKey">
    <sch:rule context="netex:Entity_Entity">
      <sch:assert id="XSD.key.Entity_Entity_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id)) or count(key('Entity_Entity_AnyVersionedKey', string-join((string(@id)), '|'))) = 1">Entity_Entity_AnyVersionedKey: <sch:name/> met (@id) = (<sch:value-of select="string-join((string(@id)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Entity_Entity_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id)">Entity_Entity_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TypeOfEntity_UniqueBy_Id_Version">
    <sch:rule context="netex:TypeOfEntity">
      <sch:assert id="XSD.unique.TypeOfEntity_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfEntity_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfEntity_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TypeOfEntity_AnyVersionedKey">
    <sch:rule context="netex:TypeOfEntity">
      <sch:assert id="XSD.key.TypeOfEntity_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfEntity_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfEntity_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TypeOfEntity_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TypeOfEntity_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Version_UniqueBy_Id_Version">
    <sch:rule context="netex:Version">
      <sch:assert id="XSD.unique.Version_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Version_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Version_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Version_AnyVersionedKey">
    <sch:rule context="netex:Version">
      <sch:assert id="XSD.key.Version_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Version_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Version_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Version_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Version_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TypeOfFrame_UniqueBy_Id_Version">
    <sch:rule context="netex:TypeOfFrame">
      <sch:assert id="XSD.unique.TypeOfFrame_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfFrame_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfFrame_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TypeOfFrame_AnyVersionedKey">
    <sch:rule context="netex:TypeOfFrame">
      <sch:assert id="XSD.key.TypeOfFrame_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfFrame_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfFrame_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TypeOfFrame_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TypeOfFrame_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.AlternativeText_UniqueBy_Id_AttributeName_UseForLanguage_Version">
    <sch:rule context="netex:AlternativeText">
      <sch:assert id="XSD.unique.AlternativeText_UniqueBy_Id_AttributeName_UseForLanguage_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@attributeName) and exists(@useForLanguage) and exists(@version)) or count(key('AlternativeText_UniqueBy_Id_AttributeName_UseForLanguage_Version', string-join((string(@id), string(@attributeName), string(@useForLanguage), string(@version)), '|'))) = 1">AlternativeText_UniqueBy_Id_AttributeName_UseForLanguage_Version: <sch:name/> met (@id, @attributeName, @useForLanguage, @version) = (<sch:value-of select="string-join((string(@id), string(@attributeName), string(@useForLanguage), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.AlternativeName_UniqueBy_Id_Version_useForLanguage">
    <sch:rule context="netex:AlternativeName">
      <sch:assert id="XSD.unique.AlternativeName_UniqueBy_Id_Version_useForLanguage" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('AlternativeName_UniqueBy_Id_Version_useForLanguage', string-join((string(@id), string(@version)), '|'))) = 1">AlternativeName_UniqueBy_Id_Version_useForLanguage: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TypeOfValidity_UniqueBy_Id_Version">
    <sch:rule context="netex:TypeOfValidity">
      <sch:assert id="XSD.unique.TypeOfValidity_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfValidity_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfValidity_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TypeOfValidity_AnyVersionedKey">
    <sch:rule context="netex:TypeOfValidity">
      <sch:assert id="XSD.key.TypeOfValidity_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfValidity_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfValidity_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TypeOfValidity_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TypeOfValidity_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ValueSet_UniqueBy_Id_Version">
    <sch:rule context="netex:ValueSet">
      <sch:assert id="XSD.unique.ValueSet_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ValueSet_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ValueSet_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ValueSet_AnyVersionedKey">
    <sch:rule context="netex:ValueSet">
      <sch:assert id="XSD.key.ValueSet_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ValueSet_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ValueSet_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ValueSet_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ValueSet_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PricingParameterSet_UniqueBy_Id_Version">
    <sch:rule context="netex:PricingParameterSet">
      <sch:assert id="XSD.unique.PricingParameterSet_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PricingParameterSet_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PricingParameterSet_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PricingParameterSet_AnyVersionedKey">
    <sch:rule context="netex:PricingParameterSet">
      <sch:assert id="XSD.key.PricingParameterSet_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PricingParameterSet_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PricingParameterSet_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PricingParameterSet_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PricingParameterSet_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ResourceFrame_UniqueBy_Id_Version">
    <sch:rule context="netex:ResourceFrame">
      <sch:assert id="XSD.unique.ResourceFrame_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ResourceFrame_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ResourceFrame_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ResourceFrame_AnyVersionedKey">
    <sch:rule context="netex:ResourceFrame">
      <sch:assert id="XSD.key.ResourceFrame_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ResourceFrame_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ResourceFrame_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ResourceFrame_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ResourceFrame_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.CompositeFrame_UniqueBy_Id_Version">
    <sch:rule context="netex:CompositeFrame">
      <sch:assert id="XSD.unique.CompositeFrame_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CompositeFrame_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">CompositeFrame_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.CompositeFrame_AnyVersionedKey">
    <sch:rule context="netex:CompositeFrame">
      <sch:assert id="XSD.key.CompositeFrame_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CompositeFrame_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">CompositeFrame_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.CompositeFrame_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">CompositeFrame_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.GeneralFrame_UniqueBy_Id_Version">
    <sch:rule context="netex:GeneralFrame">
      <sch:assert id="XSD.unique.GeneralFrame_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GeneralFrame_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">GeneralFrame_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.GeneralFrame_AnyVersionedKey">
    <sch:rule context="netex:GeneralFrame">
      <sch:assert id="XSD.key.GeneralFrame_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GeneralFrame_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">GeneralFrame_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.GeneralFrame_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">GeneralFrame_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ServiceCalendarFrame_UniqueBy_Id_Version">
    <sch:rule context="netex:ServiceCalendarFrame">
      <sch:assert id="XSD.unique.ServiceCalendarFrame_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServiceCalendarFrame_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ServiceCalendarFrame_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ServiceCalendarFrame_AnyVersionedKey">
    <sch:rule context="netex:ServiceCalendarFrame">
      <sch:assert id="XSD.key.ServiceCalendarFrame_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServiceCalendarFrame_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ServiceCalendarFrame_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ServiceCalendarFrame_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ServiceCalendarFrame_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.InfrastructureFrame_UniqueBy_Id_Version">
    <sch:rule context="netex:InfrastructureFrame">
      <sch:assert id="XSD.unique.InfrastructureFrame_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('InfrastructureFrame_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">InfrastructureFrame_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.InfrastructureFrame_AnyVersionedKey">
    <sch:rule context="netex:InfrastructureFrame">
      <sch:assert id="XSD.key.InfrastructureFrame_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('InfrastructureFrame_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">InfrastructureFrame_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.InfrastructureFrame_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">InfrastructureFrame_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.SiteFrame_UniqueBy_Id_Version">
    <sch:rule context="netex:SiteFrame">
      <sch:assert id="XSD.unique.SiteFrame_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('SiteFrame_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">SiteFrame_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.SiteFrame_AnyVersionedKey">
    <sch:rule context="netex:SiteFrame">
      <sch:assert id="XSD.key.SiteFrame_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('SiteFrame_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">SiteFrame_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.SiteFrame_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">SiteFrame_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ServiceFrame_UniqueBy_Id_Version">
    <sch:rule context="netex:ServiceFrame">
      <sch:assert id="XSD.unique.ServiceFrame_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServiceFrame_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ServiceFrame_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ServiceFrame_AnyVersionedKey">
    <sch:rule context="netex:ServiceFrame">
      <sch:assert id="XSD.key.ServiceFrame_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServiceFrame_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ServiceFrame_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ServiceFrame_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ServiceFrame_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TimetableFrame_UniqueBy_Id_Version">
    <sch:rule context="netex:TimetableFrame">
      <sch:assert id="XSD.unique.TimetableFrame_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TimetableFrame_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TimetableFrame_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TimetableFrame_AnyVersionedKey">
    <sch:rule context="netex:TimetableFrame">
      <sch:assert id="XSD.key.TimetableFrame_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TimetableFrame_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TimetableFrame_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TimetableFrame_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TimetableFrame_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.VehicleScheduleFrame_UniqueBy_Id_Version">
    <sch:rule context="netex:VehicleScheduleFrame">
      <sch:assert id="XSD.unique.VehicleScheduleFrame_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('VehicleScheduleFrame_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">VehicleScheduleFrame_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.VehicleScheduleFrame_AnyVersionedKey">
    <sch:rule context="netex:VehicleScheduleFrame">
      <sch:assert id="XSD.key.VehicleScheduleFrame_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('VehicleScheduleFrame_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">VehicleScheduleFrame_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.VehicleScheduleFrame_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">VehicleScheduleFrame_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.DriverScheduleFrame_UniqueBy_Id_Version">
    <sch:rule context="netex:DriverScheduleFrame">
      <sch:assert id="XSD.unique.DriverScheduleFrame_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DriverScheduleFrame_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">DriverScheduleFrame_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.DriverScheduleFrame_AnyVersionedKey">
    <sch:rule context="netex:DriverScheduleFrame">
      <sch:assert id="XSD.key.DriverScheduleFrame_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DriverScheduleFrame_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">DriverScheduleFrame_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.DriverScheduleFrame_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">DriverScheduleFrame_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.FareFrame_UniqueBy_Id_Version">
    <sch:rule context="netex:FareFrame">
      <sch:assert id="XSD.unique.FareFrame_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('FareFrame_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">FareFrame_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.FareFrame_AnyVersionedKey">
    <sch:rule context="netex:FareFrame">
      <sch:assert id="XSD.key.FareFrame_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('FareFrame_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">FareFrame_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.FareFrame_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">FareFrame_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.SalesTransactionFrame_UniqueBy_Id_Version">
    <sch:rule context="netex:SalesTransactionFrame">
      <sch:assert id="XSD.unique.SalesTransactionFrame_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('SalesTransactionFrame_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">SalesTransactionFrame_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.SalesTransactionFrame_AnyVersionedKey">
    <sch:rule context="netex:SalesTransactionFrame">
      <sch:assert id="XSD.key.SalesTransactionFrame_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('SalesTransactionFrame_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">SalesTransactionFrame_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.SalesTransactionFrame_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">SalesTransactionFrame_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.GeneralGroupOfEntities_UniqueBy_Id_Version">
    <sch:rule context="netex:GeneralGroupOfEntities">
      <sch:assert id="XSD.unique.GeneralGroupOfEntities_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GeneralGroupOfEntities_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">GeneralGroupOfEntities_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.GeneralGroupOfEntities_AnyVersionedKey">
    <sch:rule context="netex:GeneralGroupOfEntities">
      <sch:assert id="XSD.key.GeneralGroupOfEntities_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GeneralGroupOfEntities_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">GeneralGroupOfEntities_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.GeneralGroupOfEntities_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">GeneralGroupOfEntities_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PurposeOfGrouping_UniqueBy_Id_Version">
    <sch:rule context="netex:PurposeOfGrouping">
      <sch:assert id="XSD.unique.PurposeOfGrouping_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PurposeOfGrouping_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PurposeOfGrouping_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PurposeOfGrouping_AnyVersionedKey">
    <sch:rule context="netex:PurposeOfGrouping">
      <sch:assert id="XSD.key.PurposeOfGrouping_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PurposeOfGrouping_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PurposeOfGrouping_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PurposeOfGrouping_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PurposeOfGrouping_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Point_AnyVersionedKey">
    <sch:rule context="netex:Point | netex:RoutePoint | netex:TimingPoint | netex:ReliefPoint | netex:ParkingPoint | netex:GaragePoint | netex:ScheduledStopPoint | netex:RoadJunction | netex:RailwayJunction | netex:WireJunction | netex:ActivationPoint | netex:BeaconPoint | netex:TrafficControlPoint | netex:PathJunction | netex:FareScheduledStopPoint | netex:BorderPoint">
      <sch:assert id="XSD.key.Point_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Point_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Point_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Point_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Point_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TypeOfPoint_UniqueBy_Id_Version">
    <sch:rule context="netex:TypeOfPoint">
      <sch:assert id="XSD.unique.TypeOfPoint_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfPoint_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfPoint_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TypeOfPoint_AnyVersionedKey">
    <sch:rule context="netex:TypeOfPoint">
      <sch:assert id="XSD.key.TypeOfPoint_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfPoint_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfPoint_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TypeOfPoint_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TypeOfPoint_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Link_AnyVersionedKey">
    <sch:rule context="netex:Link | netex:RouteLink | netex:TimingLink | netex:PathLink | netex:ServiceLink | netex:RoadElement | netex:RailwayElement | netex:WireElement | netex:ActivationLink">
      <sch:assert id="XSD.key.Link_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Link_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Link_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Link_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Link_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TypeOfLink_AnyVersionedKey">
    <sch:rule context="netex:TypeOfLink">
      <sch:assert id="XSD.key.TypeOfLink_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfLink_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfLink_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TypeOfLink_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TypeOfLink_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TypeOfZone_AnyVersionedKey">
    <sch:rule context="netex:TypeOfZone">
      <sch:assert id="XSD.key.TypeOfZone_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfZone_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfZone_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TypeOfZone_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TypeOfZone_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PointOnLink_UniqueBy_Id_Version">
    <sch:rule context="netex:PointOnLink | netex:StartPointOnLink | netex:EndPointOnLink">
      <sch:assert id="XSD.unique.PointOnLink_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointOnLink_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PointOnLink_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PointOnLink_AnyVersionedKey">
    <sch:rule context="netex:PointOnLink">
      <sch:assert id="XSD.key.PointOnLink_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointOnLink_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PointOnLink_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PointOnLink_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PointOnLink_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.CommonSection_UniqueBy_Id_Version">
    <sch:rule context="netex:CommonSection">
      <sch:assert id="XSD.unique.CommonSection_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CommonSection_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">CommonSection_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.CommonSection_AnyVersionedKey">
    <sch:rule context="netex:CommonSection">
      <sch:assert id="XSD.key.CommonSection_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CommonSection_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">CommonSection_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.CommonSection_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">CommonSection_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.GeneralSection_UniqueBy_Id_Version">
    <sch:rule context="netex:GeneralSection">
      <sch:assert id="XSD.unique.GeneralSection_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GeneralSection_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">GeneralSection_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.GeneralSection_AnyVersionedKey">
    <sch:rule context="netex:GeneralSection">
      <sch:assert id="XSD.key.GeneralSection_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GeneralSection_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">GeneralSection_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.GeneralSection_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">GeneralSection_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ParentSection_AnyVersionedKey">
    <sch:rule context="netex:CommonSection | netex:GeneralSection">
      <sch:assert id="XSD.key.ParentSection_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ParentSection_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ParentSection_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ParentSection_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ParentSection_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PointOnSection_UniqueBy_Id_Version">
    <sch:rule context="netex:PointOnSection">
      <sch:assert id="XSD.unique.PointOnSection_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointOnSection_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PointOnSection_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PointOnSection_AnyVersionedKey">
    <sch:rule context="netex:PointOnSection">
      <sch:assert id="XSD.key.PointOnSection_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointOnSection_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PointOnSection_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PointOnSection_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PointOnSection_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.LinkOnSection_UniqueBy_Id_Version">
    <sch:rule context="netex:LinkOnSection">
      <sch:assert id="XSD.unique.LinkOnSection_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LinkOnSection_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">LinkOnSection_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.LinkOnSection_AnyVersionedKey">
    <sch:rule context="netex:LinkOnSection">
      <sch:assert id="XSD.key.LinkOnSection_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LinkOnSection_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">LinkOnSection_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.LinkOnSection_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">LinkOnSection_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.SectionInSequence_UniqueBy_Id_Version">
    <sch:rule context="netex:SectionInSequence">
      <sch:assert id="XSD.unique.SectionInSequence_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('SectionInSequence_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">SectionInSequence_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Zone_AnyVersionedKey">
    <sch:rule context="netex:Zone | netex:TariffZone | netex:FareZone | netex:RoutingConstraintZone | netex:ConnectionZone | netex:PointOfInterest | netex:Parking | netex:ParkingArea | netex:ParkingBay | netex:TopographicPlace | netex:Quay | netex:AccessSpace | netex:PointOfInterestSpace | netex:StopPlace | netex:Garage | netex:EquipmentPlace | netex:FlexibleArea | netex:HailAndRideArea | netex:FlexibleQuay | netex:StopPlaceEntance | netex:Entrance | netex:PointOfInterestEntrance | netex:BoardingPosition | netex:VehicleStoppingPlace | netex:VehicleEntrance | netex:TransportAdministrativeZone">
      <sch:assert id="XSD.key.Zone_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Zone_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Zone_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Zone_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Zone_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TariffZone_UniqueBy_Id_Version">
    <sch:rule context="netex:TariffZone">
      <sch:assert id="XSD.unique.TariffZone_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TariffZone_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TariffZone_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TariffZone_AnyVersionedKey">
    <sch:rule context="netex:TariffZone | netex:FareZone">
      <sch:assert id="XSD.key.TariffZone_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TariffZone_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TariffZone_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TariffZone_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TariffZone_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TypeOfProjection_UniqueBy_Id_Version">
    <sch:rule context="netex:TypeOfProjection">
      <sch:assert id="XSD.unique.TypeOfProjection_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfProjection_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfProjection_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TypeOfProjection_AnyVersionedKey">
    <sch:rule context="netex:TypeOfProjection">
      <sch:assert id="XSD.key.TypeOfProjection_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfProjection_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfProjection_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TypeOfProjection_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TypeOfProjection_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.LinkSequence_AnyVersionedKey">
    <sch:rule context="netex:Route | netex:JourneyPattern | netex:TimingPattern | netex:ServicePattern | netex:ServiceJourneyPattern | netex:DeadRunServicePattern | netex:NavigationPath">
      <sch:assert id="XSD.key.LinkSequence_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LinkSequence_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">LinkSequence_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.LinkSequence_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">LinkSequence_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PointProjection_UniqueBy_Id_Version">
    <sch:rule context="netex:PointProjection">
      <sch:assert id="XSD.unique.PointProjection_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointProjection_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PointProjection_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PointProjection_AnyVersionedKey">
    <sch:rule context="netex:PointProjection">
      <sch:assert id="XSD.key.PointProjection_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointProjection_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PointProjection_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PointProjection_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PointProjection_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.LinkProjection_UniqueBy_Id_Version">
    <sch:rule context="netex:LinkProjection">
      <sch:assert id="XSD.unique.LinkProjection_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LinkProjection_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">LinkProjection_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.LinkProjection_AnyVersionedKey">
    <sch:rule context="netex:LinkProjection">
      <sch:assert id="XSD.key.LinkProjection_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LinkProjection_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">LinkProjection_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.LinkProjection_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">LinkProjection_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ZoneProjection_UniqueBy_Id_Version">
    <sch:rule context="netex:ZoneProjection">
      <sch:assert id="XSD.unique.ZoneProjection_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ZoneProjection_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ZoneProjection_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ZoneProjection_AnyVersionedKey">
    <sch:rule context="netex:ZoneProjection">
      <sch:assert id="XSD.key.ZoneProjection_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ZoneProjection_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ZoneProjection_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ZoneProjection_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ZoneProjection_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.LinkSequenceProjection_UniqueBy_Id_Version">
    <sch:rule context="netex:LinkSequenceProjection">
      <sch:assert id="XSD.unique.LinkSequenceProjection_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LinkSequenceProjection_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">LinkSequenceProjection_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.LinkSequenceProjection_AnyVersionedKey">
    <sch:rule context="netex:LinkSequenceProjection">
      <sch:assert id="XSD.key.LinkSequenceProjection_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LinkSequenceProjection_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">LinkSequenceProjection_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.LinkSequenceProjection_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">LinkSequenceProjection_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TypeOfLinkSequence_UniqueBy_Id_Version">
    <sch:rule context="netex:TypeOfLinkSequence">
      <sch:assert id="XSD.unique.TypeOfLinkSequence_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfLinkSequence_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfLinkSequence_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TypeOfLinkSequence_AnyVersionedKey">
    <sch:rule context="netex:TypeOfLinkSequence">
      <sch:assert id="XSD.key.TypeOfLinkSequence_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfLinkSequence_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfLinkSequence_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TypeOfLinkSequence_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TypeOfLinkSequence_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.GroupOfLinkSequences_UniqueBy_Id_Version">
    <sch:rule context="netex:GroupOfLinkSequences">
      <sch:assert id="XSD.unique.GroupOfLinkSequences_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GroupOfLinkSequences_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">GroupOfLinkSequences_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.GroupOfLinkSequences_AnyVersionedKey">
    <sch:rule context="netex:GroupOfLinkSequences">
      <sch:assert id="XSD.key.GroupOfLinkSequences_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GroupOfLinkSequences_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">GroupOfLinkSequences_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.GroupOfLinkSequences_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">GroupOfLinkSequences_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.SimpleFeature_UniqueBy_Id_Version">
    <sch:rule context="netex:SimpleFeature">
      <sch:assert id="XSD.unique.SimpleFeature_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('SimpleFeature_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">SimpleFeature_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.SimpleFeature_AnyVersionedKey">
    <sch:rule context="netex:SimpleFeature">
      <sch:assert id="XSD.key.SimpleFeature_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('SimpleFeature_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">SimpleFeature_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.SimpleFeature_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">SimpleFeature_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ComplexFeature_UniqueBy_Id_Version">
    <sch:rule context="netex:ComplexFeature">
      <sch:assert id="XSD.unique.ComplexFeature_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ComplexFeature_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ComplexFeature_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ComplexFeature_AnyVersionedKey">
    <sch:rule context="netex:ComplexFeature">
      <sch:assert id="XSD.key.ComplexFeature_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ComplexFeature_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ComplexFeature_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ComplexFeature_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ComplexFeature_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TypeOfFeature_UniqueBy_Id_Version">
    <sch:rule context="netex:TypeOfFeature">
      <sch:assert id="XSD.unique.TypeOfFeature_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfFeature_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfFeature_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TypeOfFeature_AnyVersionedKey">
    <sch:rule context="netex:TypeOfFeature">
      <sch:assert id="XSD.key.TypeOfFeature_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfFeature_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfFeature_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TypeOfFeature_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TypeOfFeature_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Place_AnyVersionedKey">
    <sch:rule context="netex:Place | netex:TopographicPlace | netex:RoadAddress | netex:PostalAddress | netex:Garage | netex:StopPlace | netex:Quay | netex:BoardingPosition | netex:AccessSpace | netex:StopPlaceEntrance | netex:FlexibleStopPlace | netex:FlexibleArea | netex:HailAndRideArea | netex:PointOfInterest | netex:PointOfInterestSpace | netex:PointOfInterestEntrance | netex:PathJunction | netex:SiteEntrance | netex:Parking | netex:ParkingBay | netex:ParkingArea | netex:VehicleStoppingPlace">
      <sch:assert id="XSD.key.Place_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Place_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Place_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Place_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Place_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TypeOfOrganisation_UniqueBy_Id_Version">
    <sch:rule context="netex:TypeOfOrganisation">
      <sch:assert id="XSD.unique.TypeOfOrganisation_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfOrganisation_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfOrganisation_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TypeOfOrganisation_AnyVersionedKey">
    <sch:rule context="netex:TypeOfOrganisation">
      <sch:assert id="XSD.key.TypeOfOrganisation_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfOrganisation_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfOrganisation_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TypeOfOrganisation_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TypeOfOrganisation_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Organisation_AnyVersionedKey">
    <sch:rule context="netex:GeneralOrganisation | netex:Authority | netex:Operator | netex:ServicedOrganisation | netex:TravelAgent | netex:ManagementAgent | netex:RetailConsortium">
      <sch:assert id="XSD.key.Organisation_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Organisation_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Organisation_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Organisation_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Organisation_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.OrganisationPart_UniqueBy_Id_Version">
    <sch:rule context="netex:OrganisationPart">
      <sch:assert id="XSD.unique.OrganisationPart_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('OrganisationPart_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">OrganisationPart_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.OrganisationPart_AnyVersionedKey">
    <sch:rule context="netex:OrganisationPart">
      <sch:assert id="XSD.key.OrganisationPart_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('OrganisationPart_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">OrganisationPart_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.OrganisationPart_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">OrganisationPart_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Department_UniqueBy_Id_Version">
    <sch:rule context="netex:Department">
      <sch:assert id="XSD.unique.Department_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Department_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Department_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Department_AnyVersionedKey">
    <sch:rule context="netex:Department | netex:OperatingDepartment">
      <sch:assert id="XSD.key.Department_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Department_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Department_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Department_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Department_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Address_AnyVersionedKey">
    <sch:rule context="netex:RoadAddress | netex:PostalAddress">
      <sch:assert id="XSD.key.Address_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Address_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Address_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Address_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Address_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PostalAddress_UniqueBy_Id_Version">
    <sch:rule context="netex:PostalAddress">
      <sch:assert id="XSD.unique.PostalAddress_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PostalAddress_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PostalAddress_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PostalAddress_AnyVersionedKey">
    <sch:rule context="netex:PostalAddress">
      <sch:assert id="XSD.key.PostalAddress_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PostalAddress_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PostalAddress_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PostalAddress_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PostalAddress_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.RoadAddress_UniqueBy_Id_Version">
    <sch:rule context="netex:RoadAddress">
      <sch:assert id="XSD.unique.RoadAddress_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RoadAddress_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">RoadAddress_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.RoadAddress_AnyVersionedKey">
    <sch:rule context="netex:RoadAddress">
      <sch:assert id="XSD.key.RoadAddress_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RoadAddress_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">RoadAddress_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.RoadAddress_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">RoadAddress_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Operator_UniqueBy_Id_Version">
    <sch:rule context="netex:Operator">
      <sch:assert id="XSD.unique.Operator_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Operator_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Operator_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Operator_AnyVersionedKey">
    <sch:rule context="netex:Operator">
      <sch:assert id="XSD.key.Operator_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Operator_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Operator_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Operator_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Operator_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Authority_UniqueBy_Id_Version">
    <sch:rule context="netex:Authority">
      <sch:assert id="XSD.unique.Authority_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Authority_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Authority_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Authority_AnyVersionedKey">
    <sch:rule context="netex:Authority">
      <sch:assert id="XSD.key.Authority_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Authority_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Authority_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Authority_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Authority_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.GroupOfOperators_UniqueBy_Id_Version">
    <sch:rule context="netex:GroupOfOperators">
      <sch:assert id="XSD.unique.GroupOfOperators_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GroupOfOperators_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">GroupOfOperators_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.GroupOfOperators_AnyVersionedKey">
    <sch:rule context="netex:GroupOfOperators">
      <sch:assert id="XSD.key.GroupOfOperators_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GroupOfOperators_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">GroupOfOperators_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.GroupOfOperators_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">GroupOfOperators_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.OperatingDepartment_UniqueBy_Id_Version">
    <sch:rule context="netex:OperatingDepartment">
      <sch:assert id="XSD.unique.OperatingDepartment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('OperatingDepartment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">OperatingDepartment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.OperatingDepartment_AnyVersionedKey">
    <sch:rule context="netex:OperatingDepartment">
      <sch:assert id="XSD.key.OperatingDepartment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('OperatingDepartment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">OperatingDepartment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.OperatingDepartment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">OperatingDepartment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.OperationalContext_UniqueBy_Id_Version">
    <sch:rule context="netex:OperationalContext">
      <sch:assert id="XSD.unique.OperationalContext_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('OperationalContext_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">OperationalContext_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.OperationalContext_AnyVersionedKey">
    <sch:rule context="netex:OperationalContext">
      <sch:assert id="XSD.key.OperationalContext_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('OperationalContext_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">OperationalContext_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.OperationalContext_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">OperationalContext_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ControlCentre_UniqueBy_Id_Version">
    <sch:rule context="netex:ControlCentre">
      <sch:assert id="XSD.unique.ControlCentre_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ControlCentre_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ControlCentre_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ControlCentre_AnyVersionedKey">
    <sch:rule context="netex:ControlCentre">
      <sch:assert id="XSD.key.ControlCentre_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ControlCentre_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ControlCentre_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ControlCentre_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ControlCentre_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TransportAdministrativeZone_UniqueBy_Id_Version">
    <sch:rule context="netex:TransportAdministrativeZone">
      <sch:assert id="XSD.unique.TransportAdministrativeZone_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TransportAdministrativeZone_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TransportAdministrativeZone_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TransportAdministrativeZone_AnyVersionedKey">
    <sch:rule context="netex:TransportAdministrativeZone">
      <sch:assert id="XSD.key.TransportAdministrativeZone_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TransportAdministrativeZone_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TransportAdministrativeZone_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TransportAdministrativeZone_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TransportAdministrativeZone_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.GeneralOrganisation_UniqueBy_Id_Version">
    <sch:rule context="netex:GeneralOrganisation">
      <sch:assert id="XSD.unique.GeneralOrganisation_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GeneralOrganisation_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">GeneralOrganisation_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.GeneralOrganisation_AnyVersionedKey">
    <sch:rule context="netex:GeneralOrganisation">
      <sch:assert id="XSD.key.GeneralOrganisation_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GeneralOrganisation_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">GeneralOrganisation_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.GeneralOrganisation_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">GeneralOrganisation_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ServicedOrganisation_UniqueBy_Id_Version">
    <sch:rule context="netex:ServicedOrganisation">
      <sch:assert id="XSD.unique.ServicedOrganisation_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServicedOrganisation_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ServicedOrganisation_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ServicedOrganisation_AnyVersionedKey">
    <sch:rule context="netex:ServicedOrganisation">
      <sch:assert id="XSD.key.ServicedOrganisation_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServicedOrganisation_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ServicedOrganisation_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ServicedOrganisation_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ServicedOrganisation_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ManagementAgent_AnyVersionedKey">
    <sch:rule context="netex:ManagementAgent">
      <sch:assert id="XSD.key.ManagementAgent_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ManagementAgent_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ManagementAgent_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ManagementAgent_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ManagementAgent_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TravelAgent_AnyVersionedKey">
    <sch:rule context="netex:TravelAgent">
      <sch:assert id="XSD.key.TravelAgent_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TravelAgent_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TravelAgent_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TravelAgent_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TravelAgent_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Blacklist_UniqueBy_Id_Version">
    <sch:rule context="netex:Blacklist">
      <sch:assert id="XSD.unique.Blacklist_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Blacklist_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Blacklist_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Blacklist_AnyVersionedKey">
    <sch:rule context="netex:Blacklist">
      <sch:assert id="XSD.key.Blacklist_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Blacklist_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Blacklist_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Blacklist_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Blacklist_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Whitelist_UniqueBy_Id_Version">
    <sch:rule context="netex:Whitelist">
      <sch:assert id="XSD.unique.Whitelist_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Whitelist_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Whitelist_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Whitelist_AnyVersionedKey">
    <sch:rule context="netex:Whitelist">
      <sch:assert id="XSD.key.Whitelist_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Whitelist_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Whitelist_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Whitelist_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Whitelist_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Equipment_UniqueBy_Id_Version">
    <sch:rule context="netex:Equipment">
      <sch:assert id="XSD.unique.Equipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Equipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Equipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Equipment_AnyVersionedKey">
    <sch:rule context="netex:Equipment | netex:PlaceEquipment | netex:InstalledEquipment | netex:ActualVehicleEquipment | netex:TicketValidatorEquipment | netex:TicketingEquipment | netex:SanitaryEquipment | netex:PassengerSafetyEquipment | netex:RubbishDisposalEquipment | netex:PassengerInformationEquipment | netex:EntranceEquipment | netex:LiftEquipment | netex:EscalatorEquipment | netex:TravelatorEquipment | netex:StaircaseEquipment | netex:RampEquipment | netex:RoughSurface | netex:PlaceLighting | netex:PlaceSign | netex:PlaceSign | netex:HeadingSign | netex:GeneralSign | netex:WaitingRoomEquipment | netex:ShelterEquipment | netex:SeatingEquipment | netex:TrolleyStandEquipment | netex:LuggageLockerEquipment | netex:CycleParkingEquipment | netex:AccessVehicleEquipment | netex:WheelchairVehicleEquipment">
      <sch:assert id="XSD.key.Equipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Equipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Equipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Equipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Equipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TypeOfEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:TypeOfEquipment">
      <sch:assert id="XSD.unique.TypeOfEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TypeOfEquipment_AnyVersionedKey">
    <sch:rule context="netex:TypeOfEquipment">
      <sch:assert id="XSD.key.TypeOfEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TypeOfEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TypeOfEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PurposeOfEquipmentProfile_UniqueBy_Id_Version">
    <sch:rule context="netex:PurposeOfEquipmentProfile">
      <sch:assert id="XSD.unique.PurposeOfEquipmentProfile_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PurposeOfEquipmentProfile_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PurposeOfEquipmentProfile_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PurposeOfEquipmentProfile_AnyVersionedKey">
    <sch:rule context="netex:PurposeOfEquipmentProfile">
      <sch:assert id="XSD.key.PurposeOfEquipmentProfile_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PurposeOfEquipmentProfile_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PurposeOfEquipmentProfile_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PurposeOfEquipmentProfile_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PurposeOfEquipmentProfile_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.EquipmentPlace_UniqueBy_Id_Version">
    <sch:rule context="netex:EquipmentPlace">
      <sch:assert id="XSD.unique.EquipmentPlace_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('EquipmentPlace_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">EquipmentPlace_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.EquipmentPlace_AnyVersionedKey">
    <sch:rule context="netex:EquipmentPlace">
      <sch:assert id="XSD.key.EquipmentPlace_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('EquipmentPlace_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">EquipmentPlace_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.EquipmentPlace_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">EquipmentPlace_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.EquipmentPosition_UniqueBy_Id_Version">
    <sch:rule context="netex:EquipmentPosition">
      <sch:assert id="XSD.unique.EquipmentPosition_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('EquipmentPosition_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">EquipmentPosition_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.EquipmentPosition_AnyVersionedKey">
    <sch:rule context="netex:EquipmentPosition">
      <sch:assert id="XSD.key.EquipmentPosition_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('EquipmentPosition_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">EquipmentPosition_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.EquipmentPosition_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">EquipmentPosition_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.AccessEquipment_AnyVersionedKey">
    <sch:rule context="netex:EntranceEquipment | netex:LiftEquipment | netex:RampEquipment | netex:StaircaseEquipment | netex:EscalatorEquipment | netex:TravelatorEquipment | netex:RoughSurface | netex:PlaceLighting">
      <sch:assert id="XSD.key.AccessEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('AccessEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">AccessEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.AccessEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">AccessEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.EntranceEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:EntranceEquipment">
      <sch:assert id="XSD.unique.EntranceEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('EntranceEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">EntranceEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.EntranceEquipment_AnyVersionedKey">
    <sch:rule context="netex:EntranceEquipment">
      <sch:assert id="XSD.key.EntranceEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('EntranceEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">EntranceEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.EntranceEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">EntranceEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.LiftEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:LiftEquipment">
      <sch:assert id="XSD.unique.LiftEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LiftEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">LiftEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.LiftEquipment_AnyVersionedKey">
    <sch:rule context="netex:LiftEquipment">
      <sch:assert id="XSD.key.LiftEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LiftEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">LiftEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.LiftEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">LiftEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.StaircaseEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:StaircaseEquipment">
      <sch:assert id="XSD.unique.StaircaseEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('StaircaseEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">StaircaseEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.StaircaseEquipment_AnyVersionedKey">
    <sch:rule context="netex:StaircaseEquipment">
      <sch:assert id="XSD.key.StaircaseEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('StaircaseEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">StaircaseEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.StaircaseEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">StaircaseEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.EscalatorEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:EscalatorEquipment">
      <sch:assert id="XSD.unique.EscalatorEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('EscalatorEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">EscalatorEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.EscalatorEquipment_AnyVersionedKey">
    <sch:rule context="netex:EscalatorEquipment">
      <sch:assert id="XSD.key.EscalatorEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('EscalatorEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">EscalatorEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.EscalatorEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">EscalatorEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TravelatorEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:TravelatorEquipment">
      <sch:assert id="XSD.unique.TravelatorEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TravelatorEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TravelatorEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TravelatorEquipment_AnyVersionedKey">
    <sch:rule context="netex:TravelatorEquipment">
      <sch:assert id="XSD.key.TravelatorEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TravelatorEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TravelatorEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TravelatorEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TravelatorEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.RampEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:RampEquipment">
      <sch:assert id="XSD.unique.RampEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RampEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">RampEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.RampEquipment_AnyVersionedKey">
    <sch:rule context="netex:RampEquipment">
      <sch:assert id="XSD.key.RampEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RampEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">RampEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.RampEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">RampEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.QueuingEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:QueuingEquipment">
      <sch:assert id="XSD.unique.QueuingEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('QueuingEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">QueuingEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.QueuingEquipment_AnyVersionedKey">
    <sch:rule context="netex:QueuingEquipment">
      <sch:assert id="XSD.key.QueuingEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('QueuingEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">QueuingEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.QueuingEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">QueuingEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.CrossingEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:CrossingEquipment">
      <sch:assert id="XSD.unique.CrossingEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CrossingEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">CrossingEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.CrossingEquipment_AnyVersionedKey">
    <sch:rule context="netex:CrossingEquipment">
      <sch:assert id="XSD.key.CrossingEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CrossingEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">CrossingEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.CrossingEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">CrossingEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PlaceLighting_UniqueBy_Id_Version">
    <sch:rule context="netex:PlaceLighting">
      <sch:assert id="XSD.unique.PlaceLighting_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PlaceLighting_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PlaceLighting_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PlaceLighting_AnyVersionedKey">
    <sch:rule context="netex:PlaceLighting">
      <sch:assert id="XSD.key.PlaceLighting_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PlaceLighting_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PlaceLighting_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PlaceLighting_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PlaceLighting_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.RoughSurface_UniqueBy_Id_Version">
    <sch:rule context="netex:RoughSurface">
      <sch:assert id="XSD.unique.RoughSurface_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RoughSurface_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">RoughSurface_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.RoughSurface_AnyVersionedKey">
    <sch:rule context="netex:RoughSurface">
      <sch:assert id="XSD.key.RoughSurface_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RoughSurface_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">RoughSurface_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.RoughSurface_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">RoughSurface_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.WaitingRoomEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:WaitingRoomEquipment">
      <sch:assert id="XSD.unique.WaitingRoomEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('WaitingRoomEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">WaitingRoomEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.WaitingRoomEquipment_AnyVersionedKey">
    <sch:rule context="netex:WaitingRoomEquipment">
      <sch:assert id="XSD.key.WaitingRoomEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('WaitingRoomEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">WaitingRoomEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.WaitingRoomEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">WaitingRoomEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ShelterEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:ShelterEquipment">
      <sch:assert id="XSD.unique.ShelterEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ShelterEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ShelterEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ShelterEquipment_AnyVersionedKey">
    <sch:rule context="netex:ShelterEquipment">
      <sch:assert id="XSD.key.ShelterEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ShelterEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ShelterEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ShelterEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ShelterEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.SeatingEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:SeatingEquipment">
      <sch:assert id="XSD.unique.SeatingEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('SeatingEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">SeatingEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.SeatingEquipment_AnyVersionedKey">
    <sch:rule context="netex:SeatingEquipment">
      <sch:assert id="XSD.key.SeatingEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('SeatingEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">SeatingEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.SeatingEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">SeatingEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PlaceSign_UniqueBy_Id_Version">
    <sch:rule context="netex:PlaceSign">
      <sch:assert id="XSD.unique.PlaceSign_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PlaceSign_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PlaceSign_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PlaceSign_AnyVersionedKey">
    <sch:rule context="netex:PlaceSign">
      <sch:assert id="XSD.key.PlaceSign_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PlaceSign_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PlaceSign_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PlaceSign_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PlaceSign_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.HeadingSign_UniqueBy_Id_Version">
    <sch:rule context="netex:HeadingSign">
      <sch:assert id="XSD.unique.HeadingSign_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('HeadingSign_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">HeadingSign_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.HeadingSign_AnyVersionedKey">
    <sch:rule context="netex:HeadingSign">
      <sch:assert id="XSD.key.HeadingSign_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('HeadingSign_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">HeadingSign_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.HeadingSign_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">HeadingSign_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.GeneralSign_UniqueBy_Id_Version">
    <sch:rule context="netex:GeneralSign">
      <sch:assert id="XSD.unique.GeneralSign_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GeneralSign_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">GeneralSign_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.GeneralSign_AnyVersionedKey">
    <sch:rule context="netex:GeneralSign">
      <sch:assert id="XSD.key.GeneralSign_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GeneralSign_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">GeneralSign_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.GeneralSign_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">GeneralSign_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PassengerEquipment_AnyVersionedKey">
    <sch:rule context="netex:TicketingEquipment | netex:TicketValidatorEquipment | netex:SanitaryEquipment | netex:RubbishDisposalEquipment">
      <sch:assert id="XSD.key.PassengerEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PassengerEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PassengerEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PassengerEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PassengerEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TicketValidatorEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:TicketValidatorEquipment">
      <sch:assert id="XSD.unique.TicketValidatorEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TicketValidatorEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TicketValidatorEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TicketValidatorEquipment_AnyVersionedKey">
    <sch:rule context="netex:TicketValidatorEquipment">
      <sch:assert id="XSD.key.TicketValidatorEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TicketValidatorEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TicketValidatorEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TicketValidatorEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TicketValidatorEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TicketingEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:TicketingEquipment">
      <sch:assert id="XSD.unique.TicketingEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TicketingEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TicketingEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TicketingEquipment_AnyVersionedKey">
    <sch:rule context="netex:TicketingEquipment">
      <sch:assert id="XSD.key.TicketingEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TicketingEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TicketingEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TicketingEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TicketingEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PassengerSafetyEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:PassengerSafetyEquipment">
      <sch:assert id="XSD.unique.PassengerSafetyEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PassengerSafetyEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PassengerSafetyEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PassengerSafetyEquipment_AnyVersionedKey">
    <sch:rule context="netex:PassengerSafetyEquipment">
      <sch:assert id="XSD.key.PassengerSafetyEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PassengerSafetyEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PassengerSafetyEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PassengerSafetyEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PassengerSafetyEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.RubbishDisposalEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:RubbishDisposalEquipment">
      <sch:assert id="XSD.unique.RubbishDisposalEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RubbishDisposalEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">RubbishDisposalEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.RubbishDisposalEquipment_AnyVersionedKey">
    <sch:rule context="netex:RubbishDisposalEquipment">
      <sch:assert id="XSD.key.RubbishDisposalEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RubbishDisposalEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">RubbishDisposalEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.RubbishDisposalEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">RubbishDisposalEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.SanitaryEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:SanitaryEquipment">
      <sch:assert id="XSD.unique.SanitaryEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('SanitaryEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">SanitaryEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.SanitaryEquipment_AnyVersionedKey">
    <sch:rule context="netex:SanitaryEquipment">
      <sch:assert id="XSD.key.SanitaryEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('SanitaryEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">SanitaryEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.SanitaryEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">SanitaryEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TrolleyStandEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:TrolleyStandEquipment">
      <sch:assert id="XSD.unique.TrolleyStandEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TrolleyStandEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TrolleyStandEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TrolleyStandEquipment_AnyVersionedKey">
    <sch:rule context="netex:TrolleyStandEquipment">
      <sch:assert id="XSD.key.TrolleyStandEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TrolleyStandEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TrolleyStandEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TrolleyStandEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TrolleyStandEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.WheelchairVehicleEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:WheelchairVehicleEquipment">
      <sch:assert id="XSD.unique.WheelchairVehicleEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('WheelchairVehicleEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">WheelchairVehicleEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.WheelchairVehicleEquipment_AnyVersionedKey">
    <sch:rule context="netex:WheelchairVehicleEquipment">
      <sch:assert id="XSD.key.WheelchairVehicleEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('WheelchairVehicleEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">WheelchairVehicleEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.WheelchairVehicleEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">WheelchairVehicleEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.AccessVehicleEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:AccessVehicleEquipment">
      <sch:assert id="XSD.unique.AccessVehicleEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('AccessVehicleEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">AccessVehicleEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.AccessVehicleEquipment_AnyVersionedKey">
    <sch:rule context="netex:AccessVehicleEquipment">
      <sch:assert id="XSD.key.AccessVehicleEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('AccessVehicleEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">AccessVehicleEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.AccessVehicleEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">AccessVehicleEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.CycleParkingEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:CycleParkingEquipment">
      <sch:assert id="XSD.unique.CycleParkingEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CycleParkingEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">CycleParkingEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.CycleParkingEquipment_AnyVersionedKey">
    <sch:rule context="netex:CycleParkingEquipment">
      <sch:assert id="XSD.key.CycleParkingEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CycleParkingEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">CycleParkingEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.CycleParkingEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">CycleParkingEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.LocalService_UniqueBy_Id_Version">
    <sch:rule context="netex:LocalService">
      <sch:assert id="XSD.unique.LocalService_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LocalService_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">LocalService_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.LocalService_AnyVersionedKey">
    <sch:rule context="netex:LocalService | netex:TicketingService | netex:AssistanceService | netex:AssistanceBookingService | netex:LuggageService | netex:LeftLuggageService | netex:CustomerService | netex:ComplaintsService | netex:LostPropertyService | netex:MeetingPointService | netex:HireService | netex:MoneyService | netex:RetailService | netex:CateringService | netex:CommunicationService">
      <sch:assert id="XSD.key.LocalService_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LocalService_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">LocalService_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.LocalService_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">LocalService_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TicketingService_UniqueBy_Id_Version">
    <sch:rule context="netex:TicketingService">
      <sch:assert id="XSD.unique.TicketingService_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TicketingService_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TicketingService_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TicketingService_AnyVersionedKey">
    <sch:rule context="netex:TicketingService">
      <sch:assert id="XSD.key.TicketingService_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TicketingService_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TicketingService_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TicketingService_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TicketingService_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.AssistanceService_UniqueBy_Id_Version">
    <sch:rule context="netex:AssistanceService">
      <sch:assert id="XSD.unique.AssistanceService_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('AssistanceService_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">AssistanceService_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.AssistanceService_AnyVersionedKey">
    <sch:rule context="netex:AssistanceService">
      <sch:assert id="XSD.key.AssistanceService_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('AssistanceService_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">AssistanceService_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.AssistanceService_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">AssistanceService_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.AssistanceBookingService_UniqueBy_Id_Version">
    <sch:rule context="netex:AssistanceBookingService">
      <sch:assert id="XSD.unique.AssistanceBookingService_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('AssistanceBookingService_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">AssistanceBookingService_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.AssistanceBookingService_AnyVersionedKey">
    <sch:rule context="netex:AssistanceBookingService">
      <sch:assert id="XSD.key.AssistanceBookingService_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('AssistanceBookingService_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">AssistanceBookingService_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.AssistanceBookingService_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">AssistanceBookingService_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.LuggageService_UniqueBy_Id_Version">
    <sch:rule context="netex:LuggageService">
      <sch:assert id="XSD.unique.LuggageService_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LuggageService_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">LuggageService_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.LuggageService_AnyVersionedKey">
    <sch:rule context="netex:LuggageService">
      <sch:assert id="XSD.key.LuggageService_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LuggageService_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">LuggageService_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.LuggageService_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">LuggageService_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ComplaintsService_UniqueBy_Id_Version">
    <sch:rule context="netex:ComplaintsService">
      <sch:assert id="XSD.unique.ComplaintsService_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ComplaintsService_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ComplaintsService_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ComplaintsService_AnyVersionedKey">
    <sch:rule context="netex:ComplaintsService">
      <sch:assert id="XSD.key.ComplaintsService_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ComplaintsService_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ComplaintsService_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ComplaintsService_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ComplaintsService_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.CustomerService_UniqueBy_Id_Version">
    <sch:rule context="netex:CustomerService">
      <sch:assert id="XSD.unique.CustomerService_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CustomerService_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">CustomerService_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.CustomerService_AnyVersionedKey">
    <sch:rule context="netex:CustomerService">
      <sch:assert id="XSD.key.CustomerService_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CustomerService_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">CustomerService_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.CustomerService_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">CustomerService_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.LostPropertyService_UniqueBy_Id_Version">
    <sch:rule context="netex:LostPropertyService">
      <sch:assert id="XSD.unique.LostPropertyService_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LostPropertyService_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">LostPropertyService_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.LostPropertyService_AnyVersionedKey">
    <sch:rule context="netex:LostPropertyService">
      <sch:assert id="XSD.key.LostPropertyService_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LostPropertyService_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">LostPropertyService_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.LostPropertyService_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">LostPropertyService_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.MeetingPointService_UniqueBy_Id_Version">
    <sch:rule context="netex:MeetingPointService">
      <sch:assert id="XSD.unique.MeetingPointService_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('MeetingPointService_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">MeetingPointService_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.MeetingPointService_AnyVersionedKey">
    <sch:rule context="netex:MeetingPointService">
      <sch:assert id="XSD.key.MeetingPointService_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('MeetingPointService_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">MeetingPointService_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.MeetingPointService_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">MeetingPointService_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.HireService_UniqueBy_Id_Version">
    <sch:rule context="netex:HireService">
      <sch:assert id="XSD.unique.HireService_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('HireService_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">HireService_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.HireService_AnyVersionedKey">
    <sch:rule context="netex:HireService">
      <sch:assert id="XSD.key.HireService_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('HireService_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">HireService_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.HireService_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">HireService_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.MoneyService_UniqueBy_Id_Version">
    <sch:rule context="netex:MoneyService">
      <sch:assert id="XSD.unique.MoneyService_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('MoneyService_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">MoneyService_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.MoneyService_AnyVersionedKey">
    <sch:rule context="netex:MoneyService">
      <sch:assert id="XSD.key.MoneyService_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('MoneyService_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">MoneyService_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.MoneyService_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">MoneyService_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.RetailService_UniqueBy_Id_Version">
    <sch:rule context="netex:RetailService">
      <sch:assert id="XSD.unique.RetailService_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RetailService_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">RetailService_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.RetailService_AnyVersionedKey">
    <sch:rule context="netex:RetailService">
      <sch:assert id="XSD.key.RetailService_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RetailService_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">RetailService_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.RetailService_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">RetailService_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.CateringService_UniqueBy_Id_Version">
    <sch:rule context="netex:CateringService">
      <sch:assert id="XSD.unique.CateringService_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CateringService_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">CateringService_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.CateringService_AnyVersionedKey">
    <sch:rule context="netex:CateringService">
      <sch:assert id="XSD.key.CateringService_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CateringService_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">CateringService_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.CateringService_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">CateringService_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.CommunicationService_UniqueBy_Id_Version">
    <sch:rule context="netex:CommunicationService">
      <sch:assert id="XSD.unique.CommunicationService_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CommunicationService_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">CommunicationService_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.CommunicationService_AnyVersionedKey">
    <sch:rule context="netex:CommunicationService">
      <sch:assert id="XSD.key.CommunicationService_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CommunicationService_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">CommunicationService_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.CommunicationService_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">CommunicationService_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.AccessibilityAssessment_AnyVersionedKey">
    <sch:rule context="netex:AccessibilityAssessment">
      <sch:assert id="XSD.key.AccessibilityAssessment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('AccessibilityAssessment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">AccessibilityAssessment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.AccessibilityAssessment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">AccessibilityAssessment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.DayType_UniqueBy_Id_Version">
    <sch:rule context="netex:DayType | netex:FareDayType">
      <sch:assert id="XSD.unique.DayType_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DayType_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">DayType_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.DayType_AnyVersionedKey">
    <sch:rule context="netex:DayType | netex:OrganisationDayType | netex:FareDayType">
      <sch:assert id="XSD.key.DayType_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DayType_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">DayType_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.DayType_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">DayType_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.FareDayType_AnyVersionedKey">
    <sch:rule context="netex:FareDayType">
      <sch:assert id="XSD.key.FareDayType_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('FareDayType_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">FareDayType_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.FareDayType_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">FareDayType_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Timeband_UniqueBy_Id_Version">
    <sch:rule context="netex:Timeband">
      <sch:assert id="XSD.unique.Timeband_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Timeband_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Timeband_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Timeband_AnyVersionedKey">
    <sch:rule context="netex:Timeband">
      <sch:assert id="XSD.key.Timeband_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Timeband_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Timeband_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Timeband_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Timeband_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.GroupOfTimebands_UniqueBy_Id_Version">
    <sch:rule context="netex:GroupOfTimebands">
      <sch:assert id="XSD.unique.GroupOfTimebands_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GroupOfTimebands_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">GroupOfTimebands_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.GroupOfTimebands_AnyVersionedKey">
    <sch:rule context="netex:GroupOfTimebands">
      <sch:assert id="XSD.key.GroupOfTimebands_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GroupOfTimebands_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">GroupOfTimebands_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.GroupOfTimebands_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">GroupOfTimebands_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ServiceCalendar_UniqueBy_Id_Version">
    <sch:rule context="netex:ServiceCalendar">
      <sch:assert id="XSD.unique.ServiceCalendar_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServiceCalendar_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ServiceCalendar_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ServiceCalendar_AnyVersionedKey">
    <sch:rule context="netex:ServiceCalendar">
      <sch:assert id="XSD.key.ServiceCalendar_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServiceCalendar_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ServiceCalendar_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ServiceCalendar_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ServiceCalendar_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.OperatingDay_UniqueCalendarDateInCalendar">
    <sch:rule context="netex:ServiceCalendarFrame/netex:operatingDays/netex:OperatingDay">
      <sch:assert id="XSD.unique.OperatingDay_UniqueCalendarDateInCalendar" diagnostics="opl.uniek" test="not(exists(CalendarDate) and exists(@version)) or count(key('OperatingDay_UniqueCalendarDateInCalendar', string-join((string(CalendarDate), string(@version)), '|'))) = 1">OperatingDay_UniqueCalendarDateInCalendar: <sch:name/> met (CalendarDate, @version) = (<sch:value-of select="string-join((string(CalendarDate), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.OperatingDay_AnyVersionedKey">
    <sch:rule context="netex:OperatingDay">
      <sch:assert id="XSD.key.OperatingDay_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('OperatingDay_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">OperatingDay_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.OperatingDay_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">OperatingDay_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.OperatingPeriod_UniqueBy_Id_Version">
    <sch:rule context="netex:OperatingPeriod">
      <sch:assert id="XSD.unique.OperatingPeriod_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('OperatingPeriod_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">OperatingPeriod_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.OperatingPeriod_AnyVersionedKey">
    <sch:rule context="netex:OperatingPeriod">
      <sch:assert id="XSD.key.OperatingPeriod_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('OperatingPeriod_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">OperatingPeriod_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.OperatingPeriod_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">OperatingPeriod_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.DayTypeAssignment_UniqueBy_Id_Version">
    <sch:rule context="netex:DayTypeAssignment">
      <sch:assert id="XSD.unique.DayTypeAssignment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DayTypeAssignment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">DayTypeAssignment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.DayTypeAssignment_AnyVersionedKey">
    <sch:rule context="netex:DayTypeAssignment">
      <sch:assert id="XSD.key.DayTypeAssignment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DayTypeAssignment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">DayTypeAssignment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.DayTypeAssignment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">DayTypeAssignment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ValidityCondition_UniqueBy_Id_Version">
    <sch:rule context="netex:ValidityCondition | netex:ValidityTrigger | netex:ValidityRuleParameter">
      <sch:assert id="XSD.unique.ValidityCondition_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ValidityCondition_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ValidityCondition_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ValidityCondition_AnyVersionedKey">
    <sch:rule context="netex:ValidityCondition | netex:ValidityTrigger | netex:ValidityRuleParameter | netex:AvailabilityCondition">
      <sch:assert id="XSD.key.ValidityCondition_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ValidityCondition_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ValidityCondition_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ValidityCondition_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ValidityCondition_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.AvailabilityCondition_AnyVersionedKey">
    <sch:rule context="netex:AvailabilityCondition | netex:SimpleAvailabilityCondition | netex:ValidDuring">
      <sch:assert id="XSD.key.AvailabilityCondition_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('AvailabilityCondition_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">AvailabilityCondition_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.AvailabilityCondition_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">AvailabilityCondition_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Vehicle_UniqueBy_Id_Version">
    <sch:rule context="netex:Vehicle">
      <sch:assert id="XSD.unique.Vehicle_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Vehicle_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Vehicle_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Vehicle_UniqueRegistrationNumber">
    <sch:rule context="netex:Vehicle">
      <sch:assert id="XSD.unique.Vehicle_UniqueRegistrationNumber" diagnostics="opl.uniek" test="not(exists(RegistrationNumber) and exists(@version)) or count(key('Vehicle_UniqueRegistrationNumber', string-join((string(RegistrationNumber), string(@version)), '|'))) = 1">Vehicle_UniqueRegistrationNumber: <sch:name/> met (RegistrationNumber, @version) = (<sch:value-of select="string-join((string(RegistrationNumber), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Vehicle_AnyVersionedKey">
    <sch:rule context="netex:Vehicle">
      <sch:assert id="XSD.key.Vehicle_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Vehicle_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Vehicle_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Vehicle_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Vehicle_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.VehicleType_UniqueBy_Id_Version">
    <sch:rule context="netex:VehicleType">
      <sch:assert id="XSD.unique.VehicleType_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('VehicleType_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">VehicleType_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.VehicleType_AnyVersionedKey">
    <sch:rule context="netex:VehicleType">
      <sch:assert id="XSD.key.VehicleType_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('VehicleType_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">VehicleType_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.VehicleType_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">VehicleType_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.VehicleModel_UniqueBy_Id_Version">
    <sch:rule context="netex:VehicleModel">
      <sch:assert id="XSD.unique.VehicleModel_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('VehicleModel_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">VehicleModel_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.VehicleModel_AnyVersionedKey">
    <sch:rule context="netex:VehicleModel">
      <sch:assert id="XSD.key.VehicleModel_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('VehicleModel_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">VehicleModel_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.VehicleModel_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">VehicleModel_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.VehicleEquipmentProfile_UniqueBy_Id_Version">
    <sch:rule context="netex:VehicleEquipmentProfile">
      <sch:assert id="XSD.unique.VehicleEquipmentProfile_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('VehicleEquipmentProfile_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">VehicleEquipmentProfile_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.VehicleEquipmentProfile_AnyVersionedKey">
    <sch:rule context="netex:VehicleEquipmentProfile">
      <sch:assert id="XSD.key.VehicleEquipmentProfile_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('VehicleEquipmentProfile_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">VehicleEquipmentProfile_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.VehicleEquipmentProfile_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">VehicleEquipmentProfile_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Train_UniqueBy_Id_Version">
    <sch:rule context="netex:Train">
      <sch:assert id="XSD.unique.Train_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Train_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Train_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Train_AnyVersionedKey">
    <sch:rule context="netex:Train">
      <sch:assert id="XSD.key.Train_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Train_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Train_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Train_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Train_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.CompoundTrain_UniqueBy_Id_Version">
    <sch:rule context="netex:CompoundTrain">
      <sch:assert id="XSD.unique.CompoundTrain_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CompoundTrain_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">CompoundTrain_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.CompoundTrain_AnyVersionedKey">
    <sch:rule context="netex:CompoundTrain">
      <sch:assert id="XSD.key.CompoundTrain_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CompoundTrain_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">CompoundTrain_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.CompoundTrain_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">CompoundTrain_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TrainElement_UniqueBy_Id_Version">
    <sch:rule context="netex:TrainElement">
      <sch:assert id="XSD.unique.TrainElement_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TrainElement_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TrainElement_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TrainElement_AnyVersionedKey">
    <sch:rule context="netex:TrainElement">
      <sch:assert id="XSD.key.TrainElement_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TrainElement_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TrainElement_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TrainElement_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TrainElement_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TrainComponent_UniqueBy_Id_Version">
    <sch:rule context="netex:TrainComponent">
      <sch:assert id="XSD.unique.TrainComponent_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TrainComponent_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TrainComponent_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TrainComponent_AnyVersionedKey">
    <sch:rule context="netex:TrainComponent">
      <sch:assert id="XSD.key.TrainComponent_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TrainComponent_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TrainComponent_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TrainComponent_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TrainComponent_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TrainInCompoundTrain_UniqueBy_Id_Version">
    <sch:rule context="netex:TrainInCompoundTrain">
      <sch:assert id="XSD.unique.TrainInCompoundTrain_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TrainInCompoundTrain_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TrainInCompoundTrain_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TrainInCompoundTrain_AnyVersionedKey">
    <sch:rule context="netex:TrainInCompoundTrain">
      <sch:assert id="XSD.key.TrainInCompoundTrain_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TrainInCompoundTrain_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TrainInCompoundTrain_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TrainInCompoundTrain_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TrainInCompoundTrain_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TopographicPlace_UniqueBy_Id_Version">
    <sch:rule context="netex:TopographicPlace">
      <sch:assert id="XSD.unique.TopographicPlace_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TopographicPlace_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TopographicPlace_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TopographicPlace_AnyVersionedKey">
    <sch:rule context="netex:TopographicPlace">
      <sch:assert id="XSD.key.TopographicPlace_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TopographicPlace_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TopographicPlace_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TopographicPlace_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TopographicPlace_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Access_UniqueBy_Id_Version">
    <sch:rule context="netex:Access">
      <sch:assert id="XSD.unique.Access_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Access_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Access_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Access_AnyVersionedKey">
    <sch:rule context="netex:Access">
      <sch:assert id="XSD.key.Access_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Access_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Access_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Access_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Access_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TypeOfPlace_UniqueBy_Id_Version">
    <sch:rule context="netex:TypeOfPlace">
      <sch:assert id="XSD.unique.TypeOfPlace_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfPlace_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfPlace_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TypeOfPlace_AnyVersionedKey">
    <sch:rule context="netex:TypeOfPlace">
      <sch:assert id="XSD.key.TypeOfPlace_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfPlace_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfPlace_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TypeOfPlace_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TypeOfPlace_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TypeOfTransfer_UniqueBy_Id_Version">
    <sch:rule context="netex:TypeOfTransfer">
      <sch:assert id="XSD.unique.TypeOfTransfer_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfTransfer_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfTransfer_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TypeOfTransfer_AnyVersionedKey">
    <sch:rule context="netex:TypeOfTransfer">
      <sch:assert id="XSD.key.TypeOfTransfer_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfTransfer_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfTransfer_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TypeOfTransfer_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TypeOfTransfer_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Site_AnyVersionedKey">
    <sch:rule context="netex:StopPlace | netex:Parking | netex:PointOfInterest | netex:ServiceSite">
      <sch:assert id="XSD.key.Site_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Site_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Site_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Site_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Site_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Entrance_AnyVersionedKey">
    <sch:rule context="netex:Entrance | netex:StopPlaceEntrance | netex:PointOfInterestEntrance">
      <sch:assert id="XSD.key.Entrance_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Entrance_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Entrance_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Entrance_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Entrance_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Level_UniqueBy_Id_Version">
    <sch:rule context="netex:Level">
      <sch:assert id="XSD.unique.Level_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Level_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Level_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Level_AnyVersionedKey">
    <sch:rule context="netex:Level">
      <sch:assert id="XSD.key.Level_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Level_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Level_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Level_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Level_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ServiceSite_UniqueBy_Id_Version">
    <sch:rule context="netex:ServiceSite">
      <sch:assert id="XSD.unique.ServiceSite_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServiceSite_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ServiceSite_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ServiceSite_AnyVersionedKey">
    <sch:rule context="netex:ServiceSite">
      <sch:assert id="XSD.key.ServiceSite_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServiceSite_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ServiceSite_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ServiceSite_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ServiceSite_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.GroupOfStopPlaces_UniqueBy_Id_Version">
    <sch:rule context="netex:GroupOfStopPlaces">
      <sch:assert id="XSD.unique.GroupOfStopPlaces_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GroupOfStopPlaces_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">GroupOfStopPlaces_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.GroupOfStopPlaces_AnyVersionedKey">
    <sch:rule context="netex:GroupOfStopPlaces">
      <sch:assert id="XSD.key.GroupOfStopPlaces_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GroupOfStopPlaces_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">GroupOfStopPlaces_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.GroupOfStopPlaces_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">GroupOfStopPlaces_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.StopPlace_UniqueBy_Id_Version">
    <sch:rule context="netex:StopPlace">
      <sch:assert id="XSD.unique.StopPlace_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('StopPlace_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">StopPlace_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.StopPlace_AnyVersionedKey">
    <sch:rule context="netex:StopPlace">
      <sch:assert id="XSD.key.StopPlace_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('StopPlace_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">StopPlace_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.StopPlace_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">StopPlace_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.StopPlaceEntrance_UniqueBy_Id_Version">
    <sch:rule context="netex:StopPlaceEntrance">
      <sch:assert id="XSD.unique.StopPlaceEntrance_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('StopPlaceEntrance_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">StopPlaceEntrance_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.StopPlaceEntrance_AnyVersionedKey">
    <sch:rule context="netex:StopPlaceEntrance">
      <sch:assert id="XSD.key.StopPlaceEntrance_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('StopPlaceEntrance_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">StopPlaceEntrance_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.StopPlaceEntrance_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">StopPlaceEntrance_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.AccessSpace_UniqueBy_Id_Version">
    <sch:rule context="netex:AccessSpace">
      <sch:assert id="XSD.unique.AccessSpace_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('AccessSpace_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">AccessSpace_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.AccessSpace_AnyVersionedKey">
    <sch:rule context="netex:AccessSpace">
      <sch:assert id="XSD.key.AccessSpace_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('AccessSpace_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">AccessSpace_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.AccessSpace_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">AccessSpace_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Quay_UniqueBy_Id_Version">
    <sch:rule context="netex:Quay">
      <sch:assert id="XSD.unique.Quay_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Quay_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Quay_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Quay_AnyVersionedKey">
    <sch:rule context="netex:Quay">
      <sch:assert id="XSD.key.Quay_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Quay_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Quay_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Quay_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Quay_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.BoardingPosition_UniqueBy_Id_Version">
    <sch:rule context="netex:BoardingPosition">
      <sch:assert id="XSD.unique.BoardingPosition_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('BoardingPosition_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">BoardingPosition_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.BoardingPosition_AnyVersionedKey">
    <sch:rule context="netex:BoardingPosition">
      <sch:assert id="XSD.key.BoardingPosition_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('BoardingPosition_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">BoardingPosition_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.BoardingPosition_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">BoardingPosition_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.VehicleStoppingPlace_UniqueBy_Id_Version">
    <sch:rule context="netex:VehicleStoppingPlace">
      <sch:assert id="XSD.unique.VehicleStoppingPlace_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('VehicleStoppingPlace_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">VehicleStoppingPlace_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.VehicleStoppingPlace_AnyVersionedKey">
    <sch:rule context="netex:VehicleStoppingPlace">
      <sch:assert id="XSD.key.VehicleStoppingPlace_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('VehicleStoppingPlace_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">VehicleStoppingPlace_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.VehicleStoppingPlace_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">VehicleStoppingPlace_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.FlexibleStopPlace_UniqueBy_Id_Version">
    <sch:rule context="netex:FlexibleStopPlace">
      <sch:assert id="XSD.unique.FlexibleStopPlace_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('FlexibleStopPlace_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">FlexibleStopPlace_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.FlexibleStopPlace_AnyVersionedKey">
    <sch:rule context="netex:FlexibleStopPlace">
      <sch:assert id="XSD.key.FlexibleStopPlace_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('FlexibleStopPlace_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">FlexibleStopPlace_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.FlexibleStopPlace_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">FlexibleStopPlace_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.FlexibleArea_UniqueBy_Id_Version">
    <sch:rule context="netex:FlexibleArea">
      <sch:assert id="XSD.unique.FlexibleArea_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('FlexibleArea_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">FlexibleArea_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.FlexibleArea_AnyVersionedKey">
    <sch:rule context="netex:FlexibleArea">
      <sch:assert id="XSD.key.FlexibleArea_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('FlexibleArea_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">FlexibleArea_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.FlexibleArea_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">FlexibleArea_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PointOfInterest_UniqueBy_Id_Version">
    <sch:rule context="netex:PointOfInterest">
      <sch:assert id="XSD.unique.PointOfInterest_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointOfInterest_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PointOfInterest_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PointOfInterest_AnyVersionedKey">
    <sch:rule context="netex:PointOfInterest">
      <sch:assert id="XSD.key.PointOfInterest_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointOfInterest_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PointOfInterest_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PointOfInterest_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PointOfInterest_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PointOfInterestSpace_UniqueBy_Id_Version">
    <sch:rule context="netex:PointOfInterestSpace">
      <sch:assert id="XSD.unique.PointOfInterestSpace_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointOfInterestSpace_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PointOfInterestSpace_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PointOfInterestSpace_AnyVersionedKey">
    <sch:rule context="netex:PointOfInterestSpace">
      <sch:assert id="XSD.key.PointOfInterestSpace_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointOfInterestSpace_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PointOfInterestSpace_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PointOfInterestSpace_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PointOfInterestSpace_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PointOfInterestEntrance_UniqueBy_Id_Version">
    <sch:rule context="netex:PointOfInterestEntrance">
      <sch:assert id="XSD.unique.PointOfInterestEntrance_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointOfInterestEntrance_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PointOfInterestEntrance_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PointOfInterestEntrance_AnyVersionedKey">
    <sch:rule context="netex:PointOfInterestEntrance">
      <sch:assert id="XSD.key.PointOfInterestEntrance_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointOfInterestEntrance_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PointOfInterestEntrance_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PointOfInterestEntrance_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PointOfInterestEntrance_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PointOfInterestClassification_UniqueBy_Id_Version">
    <sch:rule context="netex:PointOfInterestClassification">
      <sch:assert id="XSD.unique.PointOfInterestClassification_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointOfInterestClassification_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PointOfInterestClassification_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PointOfInterestClassification_AnyVersionedKey">
    <sch:rule context="netex:PointOfInterestClassification">
      <sch:assert id="XSD.key.PointOfInterestClassification_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointOfInterestClassification_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PointOfInterestClassification_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PointOfInterestClassification_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PointOfInterestClassification_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PointOfInterestClassificationHierarchy_UniqueBy_Id_Version">
    <sch:rule context="netex:PointOfInterestClassificationHierarchy">
      <sch:assert id="XSD.unique.PointOfInterestClassificationHierarchy_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointOfInterestClassificationHierarchy_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PointOfInterestClassificationHierarchy_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PointOfInterestClassificationHierarchy_AnyVersionedKey">
    <sch:rule context="netex:PointOfInterestClassificationHierarchy">
      <sch:assert id="XSD.key.PointOfInterestClassificationHierarchy_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointOfInterestClassificationHierarchy_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PointOfInterestClassificationHierarchy_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PointOfInterestClassificationHierarchy_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PointOfInterestClassificationHierarchy_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Parking_UniqueBy_Id_Version">
    <sch:rule context="netex:Parking">
      <sch:assert id="XSD.unique.Parking_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Parking_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Parking_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Parking_AnyVersionedKey">
    <sch:rule context="netex:Parking">
      <sch:assert id="XSD.key.Parking_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Parking_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Parking_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Parking_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Parking_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ParkingCapacity_UniqueBy_Id_Version">
    <sch:rule context="netex:ParkingCapacity">
      <sch:assert id="XSD.unique.ParkingCapacity_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ParkingCapacity_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ParkingCapacity_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ParkingCapacity_AnyVersionedKey">
    <sch:rule context="netex:ParkingCapacity">
      <sch:assert id="XSD.key.ParkingCapacity_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ParkingCapacity_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ParkingCapacity_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ParkingCapacity_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ParkingCapacity_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ParkingArea_UniqueBy_Id_Version">
    <sch:rule context="netex:ParkingArea">
      <sch:assert id="XSD.unique.ParkingArea_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ParkingArea_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ParkingArea_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ParkingArea_AnyVersionedKey">
    <sch:rule context="netex:ParkingArea">
      <sch:assert id="XSD.key.ParkingArea_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ParkingArea_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ParkingArea_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ParkingArea_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ParkingArea_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ParkingBay_UniqueBy_Id_Version">
    <sch:rule context="netex:ParkingBay">
      <sch:assert id="XSD.unique.ParkingBay_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ParkingBay_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ParkingBay_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ParkingBay_AnyVersionedKey">
    <sch:rule context="netex:ParkingBay">
      <sch:assert id="XSD.key.ParkingBay_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ParkingBay_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ParkingBay_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ParkingBay_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ParkingBay_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ParkingPassengerEntrance_UniqueBy_Id_Version">
    <sch:rule context="netex:ParkingPassengerEntrance">
      <sch:assert id="XSD.unique.ParkingPassengerEntrance_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ParkingPassengerEntrance_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ParkingPassengerEntrance_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ParkingPassengerEntrance_AnyVersionedKey">
    <sch:rule context="netex:ParkingPassengerEntrance">
      <sch:assert id="XSD.key.ParkingPassengerEntrance_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ParkingPassengerEntrance_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ParkingPassengerEntrance_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ParkingPassengerEntrance_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ParkingPassengerEntrance_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ParkingEntranceForVehicles_UniqueBy_Id_Version">
    <sch:rule context="netex:ParkingEntranceForVehicles">
      <sch:assert id="XSD.unique.ParkingEntranceForVehicles_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ParkingEntranceForVehicles_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ParkingEntranceForVehicles_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ParkingEntranceForVehicles_AnyVersionedKey">
    <sch:rule context="netex:ParkingEntranceForVehicles">
      <sch:assert id="XSD.key.ParkingEntranceForVehicles_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ParkingEntranceForVehicles_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ParkingEntranceForVehicles_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ParkingEntranceForVehicles_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ParkingEntranceForVehicles_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ParkingTariff_UniqueBy_Id_Version">
    <sch:rule context="netex:ParkingTariff">
      <sch:assert id="XSD.unique.ParkingTariff_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ParkingTariff_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ParkingTariff_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ParkingTariff_AnyVersionedKey">
    <sch:rule context="netex:ParkingTariff">
      <sch:assert id="XSD.key.ParkingTariff_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ParkingTariff_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ParkingTariff_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ParkingTariff_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ParkingTariff_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.CheckConstraint_UniqueBy_Id_Version">
    <sch:rule context="netex:CheckConstraint">
      <sch:assert id="XSD.unique.CheckConstraint_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CheckConstraint_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">CheckConstraint_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.CheckConstraint_AnyVersionedKey">
    <sch:rule context="netex:CheckConstraint">
      <sch:assert id="XSD.key.CheckConstraint_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CheckConstraint_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">CheckConstraint_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.CheckConstraint_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">CheckConstraint_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.CheckConstraintDelay_UniqueBy_Id_Version">
    <sch:rule context="netex:CheckConstraintDelay">
      <sch:assert id="XSD.unique.CheckConstraintDelay_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CheckConstraintDelay_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">CheckConstraintDelay_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.CheckConstraintDelay_AnyVersionedKey">
    <sch:rule context="netex:CheckConstraintDelay">
      <sch:assert id="XSD.key.CheckConstraintDelay_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CheckConstraintDelay_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">CheckConstraintDelay_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.CheckConstraintDelay_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">CheckConstraintDelay_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.CheckConstraintThroughput_UniqueBy_Id_Version">
    <sch:rule context="netex:CheckConstraintThroughput">
      <sch:assert id="XSD.unique.CheckConstraintThroughput_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CheckConstraintThroughput_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">CheckConstraintThroughput_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.CheckConstraintThroughput_AnyVersionedKey">
    <sch:rule context="netex:CheckConstraintThroughput">
      <sch:assert id="XSD.key.CheckConstraintThroughput_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CheckConstraintThroughput_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">CheckConstraintThroughput_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.CheckConstraintThroughput_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">CheckConstraintThroughput_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PathLink_UniqueBy_Id_Version">
    <sch:rule context="netex:PathLink">
      <sch:assert id="XSD.unique.PathLink_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PathLink_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PathLink_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PathLink_AnyVersionedKey">
    <sch:rule context="netex:PathLink | netex:SitePathLink">
      <sch:assert id="XSD.key.PathLink_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PathLink_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PathLink_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PathLink_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PathLink_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PathJunction_UniqueBy_Id_Version">
    <sch:rule context="netex:PathJunction | netex:PathLink/netex:FromPointRef">
      <sch:assert id="XSD.unique.PathJunction_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PathJunction_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PathJunction_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PathJunction_AnyVersionedKey">
    <sch:rule context="netex:PathJunction">
      <sch:assert id="XSD.key.PathJunction_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PathJunction_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PathJunction_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PathJunction_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PathJunction_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.NavigationPath_UniqueBy_Id_Version">
    <sch:rule context="netex:NavigationPath">
      <sch:assert id="XSD.unique.NavigationPath_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('NavigationPath_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">NavigationPath_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.NavigationPath_AnyVersionedKey">
    <sch:rule context="netex:NavigationPath">
      <sch:assert id="XSD.key.NavigationPath_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('NavigationPath_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">NavigationPath_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.NavigationPath_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">NavigationPath_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.NavigationPathAssignment_UniqueBy_Id_Version">
    <sch:rule context="netex:NavigationPathAssignment">
      <sch:assert id="XSD.unique.NavigationPathAssignment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('NavigationPathAssignment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">NavigationPathAssignment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.NavigationPathAssignment_AnyVersionedKey">
    <sch:rule context="netex:NavigationPathAssignment">
      <sch:assert id="XSD.key.NavigationPathAssignment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('NavigationPathAssignment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">NavigationPathAssignment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.NavigationPathAssignment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">NavigationPathAssignment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PathLinkInSequence_UniqueBy_Id_Version">
    <sch:rule context="netex:PathLinkInSequence">
      <sch:assert id="XSD.unique.PathLinkInSequence_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PathLinkInSequence_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PathLinkInSequence_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PathLinkInSequence_AnyVersionedKey">
    <sch:rule context="netex:PathLinkInSequence">
      <sch:assert id="XSD.key.PathLinkInSequence_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PathLinkInSequence_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PathLinkInSequence_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PathLinkInSequence_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PathLinkInSequence_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PlaceInSequence_UniqueBy_Id_Version">
    <sch:rule context="netex:PlaceInSequence">
      <sch:assert id="XSD.unique.PlaceInSequence_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PlaceInSequence_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PlaceInSequence_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PlaceInSequence_AnyVersionedKey">
    <sch:rule context="netex:PlaceInSequence">
      <sch:assert id="XSD.key.PlaceInSequence_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PlaceInSequence_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PlaceInSequence_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PlaceInSequence_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PlaceInSequence_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.AccessSummary_UniqueBy_Id_Version">
    <sch:rule context="netex:AccessSummary">
      <sch:assert id="XSD.unique.AccessSummary_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('AccessSummary_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">AccessSummary_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.AccessSummary_AnyVersionedKey">
    <sch:rule context="netex:AccessSummary">
      <sch:assert id="XSD.key.AccessSummary_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('AccessSummary_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">AccessSummary_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.AccessSummary_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">AccessSummary_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.RoadJunction_UniqueBy_Id_Version">
    <sch:rule context="netex:RoadJunction">
      <sch:assert id="XSD.unique.RoadJunction_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RoadJunction_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">RoadJunction_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.RoadJunction_AnyVersionedKey">
    <sch:rule context="netex:RoadJunction">
      <sch:assert id="XSD.key.RoadJunction_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RoadJunction_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">RoadJunction_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.RoadJunction_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">RoadJunction_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.RoadElement_UniqueBy_Id_Version">
    <sch:rule context="netex:RoadElement">
      <sch:assert id="XSD.unique.RoadElement_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RoadElement_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">RoadElement_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.RoadElement_AnyVersionedKey">
    <sch:rule context="netex:RoadElement">
      <sch:assert id="XSD.key.RoadElement_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RoadElement_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">RoadElement_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.RoadElement_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">RoadElement_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.RailwayJunction_UniqueBy_Id_Version">
    <sch:rule context="netex:RailwayJunction">
      <sch:assert id="XSD.unique.RailwayJunction_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RailwayJunction_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">RailwayJunction_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.RailwayJunction_AnyVersionedKey">
    <sch:rule context="netex:RailwayJunction">
      <sch:assert id="XSD.key.RailwayJunction_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RailwayJunction_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">RailwayJunction_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.RailwayJunction_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">RailwayJunction_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.RailwayElement_UniqueBy_Id_Version">
    <sch:rule context="netex:RailwayElement">
      <sch:assert id="XSD.unique.RailwayElement_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RailwayElement_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">RailwayElement_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.RailwayElement_AnyVersionedKey">
    <sch:rule context="netex:RailwayElement">
      <sch:assert id="XSD.key.RailwayElement_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RailwayElement_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">RailwayElement_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.RailwayElement_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">RailwayElement_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.WireJunction_UniqueBy_Id_Version">
    <sch:rule context="netex:WireJunction">
      <sch:assert id="XSD.unique.WireJunction_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('WireJunction_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">WireJunction_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.WireJunction_AnyVersionedKey">
    <sch:rule context="netex:WireJunction">
      <sch:assert id="XSD.key.WireJunction_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('WireJunction_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">WireJunction_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.WireJunction_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">WireJunction_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.WireElement_UniqueBy_Id_Version">
    <sch:rule context="netex:WireElement">
      <sch:assert id="XSD.unique.WireElement_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('WireElement_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">WireElement_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.WireElement_AnyVersionedKey">
    <sch:rule context="netex:WireElement">
      <sch:assert id="XSD.key.WireElement_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('WireElement_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">WireElement_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.WireElement_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">WireElement_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.InfrastructurePoint_AnyVersionedKey">
    <sch:rule context="netex:RoadJunction | netex:RailwayJunction | netex:WireJunction">
      <sch:assert id="XSD.key.InfrastructurePoint_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('InfrastructurePoint_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">InfrastructurePoint_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.InfrastructurePoint_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">InfrastructurePoint_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.InfrastructureLink_AnyVersionedKey">
    <sch:rule context="netex:RoadElement | netex:RailwayElement | netex:Element">
      <sch:assert id="XSD.key.InfrastructureLink_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('InfrastructureLink_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">InfrastructureLink_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.InfrastructureLink_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">InfrastructureLink_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.VehicleTypeAtPoint_UniqueBy_Id_Version">
    <sch:rule context="netex:VehicleTypeAtPoint">
      <sch:assert id="XSD.unique.VehicleTypeAtPoint_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('VehicleTypeAtPoint_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">VehicleTypeAtPoint_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.VehicleTypeAtPoint_AnyVersionedKey">
    <sch:rule context="netex:VehicleTypeAtPoint">
      <sch:assert id="XSD.key.VehicleTypeAtPoint_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('VehicleTypeAtPoint_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">VehicleTypeAtPoint_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.VehicleTypeAtPoint_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">VehicleTypeAtPoint_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.RestrictedManoeuvre_UniqueBy_Id_Version">
    <sch:rule context="netex:RestrictedManoeuvre">
      <sch:assert id="XSD.unique.RestrictedManoeuvre_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RestrictedManoeuvre_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">RestrictedManoeuvre_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.RestrictedManoeuvre_AnyVersionedKey">
    <sch:rule context="netex:RestrictedManoeuvre">
      <sch:assert id="XSD.key.RestrictedManoeuvre_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RestrictedManoeuvre_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">RestrictedManoeuvre_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.RestrictedManoeuvre_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">RestrictedManoeuvre_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.OvertakingPossibility_UniqueBy_Id_Version">
    <sch:rule context="netex:OvertakingPossibility">
      <sch:assert id="XSD.unique.OvertakingPossibility_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('OvertakingPossibility_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">OvertakingPossibility_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.OvertakingPossibility_AnyVersionedKey">
    <sch:rule context="netex:OvertakingPossibility">
      <sch:assert id="XSD.key.OvertakingPossibility_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('OvertakingPossibility_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">OvertakingPossibility_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.OvertakingPossibility_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">OvertakingPossibility_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.MeetingRestriction_UniqueBy_Id_Version">
    <sch:rule context="netex:MeetingRestriction">
      <sch:assert id="XSD.unique.MeetingRestriction_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('MeetingRestriction_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">MeetingRestriction_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.MeetingRestriction_AnyVersionedKey">
    <sch:rule context="netex:MeetingRestriction">
      <sch:assert id="XSD.key.MeetingRestriction_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('MeetingRestriction_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">MeetingRestriction_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.MeetingRestriction_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">MeetingRestriction_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ActivationPoint_UniqueBy_Id_Version">
    <sch:rule context="netex:ActivationPoint">
      <sch:assert id="XSD.unique.ActivationPoint_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ActivationPoint_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ActivationPoint_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ActivationPoint_AnyVersionedKey">
    <sch:rule context="netex:ActivationPoint | netex:BeaconPoint">
      <sch:assert id="XSD.key.ActivationPoint_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ActivationPoint_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ActivationPoint_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ActivationPoint_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ActivationPoint_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ActivationLink_UniqueBy_Id_Version">
    <sch:rule context="netex:ActivationLink">
      <sch:assert id="XSD.unique.ActivationLink_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ActivationLink_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ActivationLink_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ActivationLink_AnyVersionedKey">
    <sch:rule context="netex:ActivationLink">
      <sch:assert id="XSD.key.ActivationLink_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ActivationLink_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ActivationLink_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ActivationLink_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ActivationLink_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.BeaconPoint_UniqueBy_Id_Version">
    <sch:rule context="netex:BeaconPoint">
      <sch:assert id="XSD.unique.BeaconPoint_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('BeaconPoint_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">BeaconPoint_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.BeaconPoint_AnyVersionedKey">
    <sch:rule context="netex:BeaconPoint">
      <sch:assert id="XSD.key.BeaconPoint_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('BeaconPoint_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">BeaconPoint_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.BeaconPoint_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">BeaconPoint_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TrafficControlPoint_UniqueBy_Id_Version">
    <sch:rule context="netex:TrafficControlPoint">
      <sch:assert id="XSD.unique.TrafficControlPoint_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TrafficControlPoint_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TrafficControlPoint_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TrafficControlPoint_AnyVersionedKey">
    <sch:rule context="netex:TrafficControlPoint">
      <sch:assert id="XSD.key.TrafficControlPoint_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TrafficControlPoint_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TrafficControlPoint_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TrafficControlPoint_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TrafficControlPoint_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ActivationAssignment_UniqueBy_Id_Version">
    <sch:rule context="netex:ActivationAssignment">
      <sch:assert id="XSD.unique.ActivationAssignment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ActivationAssignment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ActivationAssignment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ActivationAssignment_AnyVersionedKey">
    <sch:rule context="netex:ActivationAssignment">
      <sch:assert id="XSD.key.ActivationAssignment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ActivationAssignment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ActivationAssignment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ActivationAssignment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ActivationAssignment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TypeOfActivation_UniqueBy_Id_Version">
    <sch:rule context="netex:TypeOfActivation">
      <sch:assert id="XSD.unique.TypeOfActivation_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfActivation_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfActivation_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TypeOfActivation_AnyVersionedKey">
    <sch:rule context="netex:TypeOfActivation">
      <sch:assert id="XSD.key.TypeOfActivation_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfActivation_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfActivation_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TypeOfActivation_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TypeOfActivation_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Network_UniqueBy_Id_Version">
    <sch:rule context="netex:Network">
      <sch:assert id="XSD.unique.Network_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Network_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Network_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Network_AnyVersionedKey">
    <sch:rule context="netex:Network">
      <sch:assert id="XSD.key.Network_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Network_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Network_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Network_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Network_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Line_UniqueBy_Id_Version">
    <sch:rule context="netex:Line">
      <sch:assert id="XSD.unique.Line_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Line_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Line_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Line_AnyVersionedKey">
    <sch:rule context="netex:Line | netex:FlexibleLine">
      <sch:assert id="XSD.key.Line_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Line_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Line_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Line_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Line_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.GroupOfLines_UniqueBy_Id_Version">
    <sch:rule context="netex:GroupOfLines">
      <sch:assert id="XSD.unique.GroupOfLines_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GroupOfLines_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">GroupOfLines_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.GroupOfLines_AnyVersionedKey">
    <sch:rule context="netex:GroupOfLines | netex:Network">
      <sch:assert id="XSD.key.GroupOfLines_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GroupOfLines_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">GroupOfLines_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.GroupOfLines_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">GroupOfLines_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.AllowedLineDirection_UniqueBy_Id_Version">
    <sch:rule context="netex:AllowedLineDirection">
      <sch:assert id="XSD.unique.AllowedLineDirection_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('AllowedLineDirection_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">AllowedLineDirection_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.AllowedLineDirection_AnyVersionedKey">
    <sch:rule context="netex:AllowedLineDirection">
      <sch:assert id="XSD.key.AllowedLineDirection_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('AllowedLineDirection_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">AllowedLineDirection_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.AllowedLineDirection_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">AllowedLineDirection_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Direction_UniqueBy_Id_Version">
    <sch:rule context="netex:Direction">
      <sch:assert id="XSD.unique.Direction_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Direction_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Direction_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Direction_AnyVersionedKey">
    <sch:rule context="netex:Direction">
      <sch:assert id="XSD.key.Direction_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Direction_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Direction_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Direction_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Direction_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Route_UniqueBy_Id_Version">
    <sch:rule context="netex:Route">
      <sch:assert id="XSD.unique.Route_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Route_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Route_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Route_AnyVersionedKey">
    <sch:rule context="netex:Route">
      <sch:assert id="XSD.key.Route_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Route_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Route_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Route_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Route_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.RoutePoint_UniqueBy_Id_Version">
    <sch:rule context="netex:RoutePoint">
      <sch:assert id="XSD.unique.RoutePoint_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RoutePoint_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">RoutePoint_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.RoutePoint_AnyVersionedKey">
    <sch:rule context="netex:RoutePoint">
      <sch:assert id="XSD.key.RoutePoint_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RoutePoint_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">RoutePoint_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.RoutePoint_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">RoutePoint_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.RouteLink_UniqueBy_Id_Version">
    <sch:rule context="netex:RouteLink">
      <sch:assert id="XSD.unique.RouteLink_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RouteLink_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">RouteLink_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.RouteLink_AnyVersionedKey">
    <sch:rule context="netex:RouteLink">
      <sch:assert id="XSD.key.RouteLink_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RouteLink_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">RouteLink_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.RouteLink_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">RouteLink_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PointOnRoute_UniqueBy_Id_Version">
    <sch:rule context="netex:PointOnRoute">
      <sch:assert id="XSD.unique.PointOnRoute_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointOnRoute_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PointOnRoute_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PointOnRoute_AnyVersionedKey">
    <sch:rule context="netex:PointOnRoute">
      <sch:assert id="XSD.key.PointOnRoute_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointOnRoute_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PointOnRoute_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PointOnRoute_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PointOnRoute_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.CrewBase_UniqueBy_Id_Version">
    <sch:rule context="netex:CrewBase">
      <sch:assert id="XSD.unique.CrewBase_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CrewBase_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">CrewBase_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.CrewBase_AnyVersionedKey">
    <sch:rule context="netex:CrewBase">
      <sch:assert id="XSD.key.CrewBase_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CrewBase_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">CrewBase_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.CrewBase_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">CrewBase_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Garage_UniqueBy_Id_Version">
    <sch:rule context="netex:Garage">
      <sch:assert id="XSD.unique.Garage_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Garage_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Garage_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Garage_AnyVersionedKey">
    <sch:rule context="netex:Garage">
      <sch:assert id="XSD.key.Garage_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Garage_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Garage_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Garage_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Garage_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ReliefPoint_UniqueBy_Id_Version">
    <sch:rule context="netex:ReliefPoint">
      <sch:assert id="XSD.unique.ReliefPoint_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ReliefPoint_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ReliefPoint_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ReliefPoint_AnyVersionedKey">
    <sch:rule context="netex:ReliefPoint | netex:GaragePoint | netex:ParkingPoint">
      <sch:assert id="XSD.key.ReliefPoint_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ReliefPoint_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ReliefPoint_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ReliefPoint_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ReliefPoint_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.GaragePoint_UniqueBy_Id_Version">
    <sch:rule context="netex:GaragePoint">
      <sch:assert id="XSD.unique.GaragePoint_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GaragePoint_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">GaragePoint_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.GaragePoint_AnyVersionedKey">
    <sch:rule context="netex:GaragePoint | netex:ParkingPoint">
      <sch:assert id="XSD.key.GaragePoint_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GaragePoint_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">GaragePoint_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.GaragePoint_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">GaragePoint_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ParkingPoint_UniqueBy_Id_Version">
    <sch:rule context="netex:ParkingPoint">
      <sch:assert id="XSD.unique.ParkingPoint_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ParkingPoint_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ParkingPoint_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ParkingPoint_AnyVersionedKey">
    <sch:rule context="netex:ParkingPoint">
      <sch:assert id="XSD.key.ParkingPoint_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ParkingPoint_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ParkingPoint_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ParkingPoint_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ParkingPoint_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.DestinationDisplay_UniqueBy_Id_Version">
    <sch:rule context="netex:DestinationDisplay">
      <sch:assert id="XSD.unique.DestinationDisplay_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DestinationDisplay_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">DestinationDisplay_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.DestinationDisplay_AnyVersionedKey">
    <sch:rule context="netex:DestinationDisplay">
      <sch:assert id="XSD.key.DestinationDisplay_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DestinationDisplay_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">DestinationDisplay_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.DestinationDisplay_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">DestinationDisplay_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Notice_UniqueBy_Id_Version">
    <sch:rule context="netex:Notice">
      <sch:assert id="XSD.unique.Notice_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Notice_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Notice_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Notice_AnyVersionedKey">
    <sch:rule context="netex:Notice">
      <sch:assert id="XSD.key.Notice_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Notice_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Notice_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Notice_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Notice_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.NoticeAssignment_UniqueBy_Id_Version">
    <sch:rule context="netex:NoticeAssignment">
      <sch:assert id="XSD.unique.NoticeAssignment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('NoticeAssignment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">NoticeAssignment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.NoticeAssignment_AnyVersionedKey">
    <sch:rule context="netex:NoticeAssignment">
      <sch:assert id="XSD.key.NoticeAssignment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('NoticeAssignment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">NoticeAssignment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.NoticeAssignment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">NoticeAssignment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.SalesNoticeAssignment_UniqueBy_Id_Version">
    <sch:rule context="netex:SalesNoticeAssignment">
      <sch:assert id="XSD.unique.SalesNoticeAssignment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('SalesNoticeAssignment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">SalesNoticeAssignment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.SalesNoticeAssignment_AnyVersionedKey">
    <sch:rule context="netex:SalesNoticeAssignment">
      <sch:assert id="XSD.key.SalesNoticeAssignment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('SalesNoticeAssignment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">SalesNoticeAssignment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.SalesNoticeAssignment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">SalesNoticeAssignment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.LineNetwork_UniqueBy_Id_Version">
    <sch:rule context="netex:LineNetwork">
      <sch:assert id="XSD.unique.LineNetwork_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LineNetwork_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">LineNetwork_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.LineNetwork_AnyVersionedKey">
    <sch:rule context="netex:LineNetwork">
      <sch:assert id="XSD.key.LineNetwork_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LineNetwork_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">LineNetwork_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.LineNetwork_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">LineNetwork_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.LineSection_UniqueBy_Id_Version">
    <sch:rule context="netex:LineSection">
      <sch:assert id="XSD.unique.LineSection_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LineSection_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">LineSection_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.LineSection_AnyVersionedKey">
    <sch:rule context="netex:LineSection">
      <sch:assert id="XSD.key.LineSection_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LineSection_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">LineSection_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.LineSection_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">LineSection_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TimingPoint_UniqueBy_Id_Version">
    <sch:rule context="netex:TimingPoint">
      <sch:assert id="XSD.unique.TimingPoint_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TimingPoint_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TimingPoint_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TimingPoint_AnyVersionedKey">
    <sch:rule context="netex:TimingPoint | netex:ScheduledStopPoint | netex:ReliefPoint | netex:GaragePoint | netex:ParkingPoint | netex:FareScheduledStopPoint">
      <sch:assert id="XSD.key.TimingPoint_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TimingPoint_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TimingPoint_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TimingPoint_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TimingPoint_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TimingLink_UniqueBy_Id_Version">
    <sch:rule context="netex:TimingLink">
      <sch:assert id="XSD.unique.TimingLink_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TimingLink_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TimingLink_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TimingLink_AnyVersionedKey">
    <sch:rule context="netex:TimingLink | netex:ServiceLink">
      <sch:assert id="XSD.key.TimingLink_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TimingLink_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TimingLink_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TimingLink_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TimingLink_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TimingPattern_UniqueBy_Id_Version">
    <sch:rule context="netex:TimingPattern">
      <sch:assert id="XSD.unique.TimingPattern_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TimingPattern_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TimingPattern_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TimingPattern_AnyVersionedKey">
    <sch:rule context="netex:TimingPattern">
      <sch:assert id="XSD.key.TimingPattern_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TimingPattern_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TimingPattern_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TimingPattern_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TimingPattern_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PointInTimingPattern_UniqueBy_Id_Version">
    <sch:rule context="netex:PointInTimingPattern">
      <sch:assert id="XSD.unique.PointInTimingPattern_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointInTimingPattern_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PointInTimingPattern_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PointInTimingPatternChild_AnyVersionedKey">
    <sch:rule context="netex:PointInTimingPattern">
      <sch:assert id="XSD.key.PointInTimingPatternChild_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointInTimingPatternChild_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PointInTimingPatternChild_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PointInTimingPatternChild_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PointInTimingPatternChild_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ScheduledStopPoint_UniqueBy_Id_Version">
    <sch:rule context="netex:ScheduledStopPoint | netex:FareScheduledStopPoint">
      <sch:assert id="XSD.unique.ScheduledStopPoint_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ScheduledStopPoint_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ScheduledStopPoint_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ScheduledStopPoint_AnyVersionedKey">
    <sch:rule context="netex:ScheduledStopPoint | netex:FareScheduledStopPoint">
      <sch:assert id="XSD.key.ScheduledStopPoint_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ScheduledStopPoint_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ScheduledStopPoint_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ScheduledStopPoint_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ScheduledStopPoint_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ServiceLink_UniqueBy_Id_Version">
    <sch:rule context="netex:ServiceLink">
      <sch:assert id="XSD.unique.ServiceLink_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServiceLink_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ServiceLink_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ServiceLink_AnyVersionedKey">
    <sch:rule context="netex:ServiceLink">
      <sch:assert id="XSD.key.ServiceLink_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServiceLink_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ServiceLink_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ServiceLink_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ServiceLink_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.StopArea_UniqueBy_Id_Version">
    <sch:rule context="netex:StopArea">
      <sch:assert id="XSD.unique.StopArea_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('StopArea_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">StopArea_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.StopArea_AnyVersionedKey">
    <sch:rule context="netex:StopArea">
      <sch:assert id="XSD.key.StopArea_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('StopArea_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">StopArea_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.StopArea_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">StopArea_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.DefaultConnection_UniqueBy_Id_Version">
    <sch:rule context="netex:DefaultConnection">
      <sch:assert id="XSD.unique.DefaultConnection_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DefaultConnection_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">DefaultConnection_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.DefaultConnection_AnyVersionedKey">
    <sch:rule context="netex:DefaultConnection">
      <sch:assert id="XSD.key.DefaultConnection_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DefaultConnection_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">DefaultConnection_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.DefaultConnection_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">DefaultConnection_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Connection_UniqueBy_Id_Version">
    <sch:rule context="netex:Connection">
      <sch:assert id="XSD.unique.Connection_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Connection_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Connection_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Connection_AnyVersionedKey">
    <sch:rule context="netex:Connection">
      <sch:assert id="XSD.key.Connection_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Connection_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Connection_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Connection_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Connection_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.SiteConnection_UniqueBy_Id_Version">
    <sch:rule context="netex:SiteConnection">
      <sch:assert id="XSD.unique.SiteConnection_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('SiteConnection_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">SiteConnection_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.SiteConnection_AnyVersionedKey">
    <sch:rule context="netex:SiteConnection">
      <sch:assert id="XSD.key.SiteConnection_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('SiteConnection_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">SiteConnection_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.SiteConnection_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">SiteConnection_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.RoutingConstraintZone_UniqueBy_Id_Version">
    <sch:rule context="netex:RoutingConstraintZone">
      <sch:assert id="XSD.unique.RoutingConstraintZone_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RoutingConstraintZone_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">RoutingConstraintZone_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.RoutingConstraintZone_AnyVersionedKey">
    <sch:rule context="netex:RoutingConstraintZone">
      <sch:assert id="XSD.key.RoutingConstraintZone_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RoutingConstraintZone_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">RoutingConstraintZone_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.RoutingConstraintZone_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">RoutingConstraintZone_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ServiceExclusion_UniqueBy_Id_Version">
    <sch:rule context="netex:ServiceExclusion">
      <sch:assert id="XSD.unique.ServiceExclusion_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServiceExclusion_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ServiceExclusion_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ServiceExclusion_AnyVersionedKey">
    <sch:rule context="netex:ServiceExclusion">
      <sch:assert id="XSD.key.ServiceExclusion_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServiceExclusion_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ServiceExclusion_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ServiceExclusion_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ServiceExclusion_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.InterchangeRule_UniqueBy_Id_Version">
    <sch:rule context="netex:InterchangeRule">
      <sch:assert id="XSD.unique.InterchangeRule_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('InterchangeRule_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">InterchangeRule_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.InterchangeRule_AnyVersionedKey">
    <sch:rule context="netex:InterchangeRule">
      <sch:assert id="XSD.key.InterchangeRule_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('InterchangeRule_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">InterchangeRule_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.InterchangeRule_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">InterchangeRule_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TransferRestriction_UniqueBy_Id_Version">
    <sch:rule context="netex:TransferRestriction">
      <sch:assert id="XSD.unique.TransferRestriction_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TransferRestriction_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TransferRestriction_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TransferRestriction_AnyVersionedKey">
    <sch:rule context="netex:TransferRestriction">
      <sch:assert id="XSD.key.TransferRestriction_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TransferRestriction_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TransferRestriction_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TransferRestriction_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TransferRestriction_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PassengerStopAssignment_UniqueBy_Id_Version">
    <sch:rule context="netex:PassengerStopAssignment">
      <sch:assert id="XSD.unique.PassengerStopAssignment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PassengerStopAssignment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PassengerStopAssignment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PassengerStopAssignment_AnyVersionedKey">
    <sch:rule context="netex:PassengerStopAssignment">
      <sch:assert id="XSD.key.PassengerStopAssignment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PassengerStopAssignment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PassengerStopAssignment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PassengerStopAssignment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PassengerStopAssignment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TrainStopAssignment_UniqueBy_Id_Version">
    <sch:rule context="netex:TrainStopAssignment">
      <sch:assert id="XSD.unique.TrainStopAssignment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TrainStopAssignment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TrainStopAssignment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TrainStopAssignment_AnyVersionedKey">
    <sch:rule context="netex:TrainStopAssignment">
      <sch:assert id="XSD.key.TrainStopAssignment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TrainStopAssignment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TrainStopAssignment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TrainStopAssignment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TrainStopAssignment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TrainComponentLabelAssignment_UniqueBy_Id_Version">
    <sch:rule context="netex:TrainComponentLabelAssignment">
      <sch:assert id="XSD.unique.TrainComponentLabelAssignment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TrainComponentLabelAssignment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TrainComponentLabelAssignment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TrainComponentLabelAssignment_AnyVersionedKey">
    <sch:rule context="netex:TrainComponentLabelAssignment">
      <sch:assert id="XSD.key.TrainComponentLabelAssignment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TrainComponentLabelAssignment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TrainComponentLabelAssignment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TrainComponentLabelAssignment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TrainComponentLabelAssignment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.DynamicStopAssignment_UniqueBy_Id_Version">
    <sch:rule context="netex:DynamicStopAssignment">
      <sch:assert id="XSD.unique.DynamicStopAssignment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DynamicStopAssignment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">DynamicStopAssignment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.DynamicStopAssignment_AnyVersionedKey">
    <sch:rule context="netex:DynamicStopAssignment">
      <sch:assert id="XSD.key.DynamicStopAssignment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DynamicStopAssignment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">DynamicStopAssignment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.DynamicStopAssignment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">DynamicStopAssignment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.VehicleTypeStopAssignment_UniqueBy_Id_Version">
    <sch:rule context="netex:VehicleTypeStopAssignment">
      <sch:assert id="XSD.unique.VehicleTypeStopAssignment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('VehicleTypeStopAssignment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">VehicleTypeStopAssignment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.VehicleTypeStopAssignment_AnyVersionedKey">
    <sch:rule context="netex:VehicleTypeStopAssignment">
      <sch:assert id="XSD.key.VehicleTypeStopAssignment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('VehicleTypeStopAssignment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">VehicleTypeStopAssignment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.VehicleTypeStopAssignment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">VehicleTypeStopAssignment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.JourneyPattern_UniqueBy_Id_Version">
    <sch:rule context="netex:JourneyPattern | netex:ServiceJourneyPattern | netex:DeadRunJourneyPattern">
      <sch:assert id="XSD.unique.JourneyPattern_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyPattern_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">JourneyPattern_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.JourneyPattern_AnyVersionedKey">
    <sch:rule context="netex:JourneyPattern | netex:ServiceJourneyPattern | netex:DeadRunJourneyPattern">
      <sch:assert id="XSD.key.JourneyPattern_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyPattern_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">JourneyPattern_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.JourneyPattern_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">JourneyPattern_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PointInJourneyPattern_UniqueBy_Id_Version">
    <sch:rule context="netex:PointInJourneyPattern">
      <sch:assert id="XSD.unique.PointInJourneyPattern_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointInJourneyPattern_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PointInJourneyPattern_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PointInJourneyPattern_AnyVersionedKey">
    <sch:rule context="netex:PointInJourneyPattern | netex:TimingPointInJourneyPattern | netex:StopPointInJourneyPattern">
      <sch:assert id="XSD.key.PointInJourneyPattern_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PointInJourneyPattern_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PointInJourneyPattern_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PointInJourneyPattern_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PointInJourneyPattern_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TimingPointInJourneyPattern_UniqueBy_Id_Version">
    <sch:rule context="netex:TimingPointInJourneyPattern">
      <sch:assert id="XSD.unique.TimingPointInJourneyPattern_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TimingPointInJourneyPattern_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TimingPointInJourneyPattern_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TimingPointInJourneyPattern_AnyVersionedKey">
    <sch:rule context="netex:TimingPointInJourneyPattern">
      <sch:assert id="XSD.key.TimingPointInJourneyPattern_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TimingPointInJourneyPattern_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TimingPointInJourneyPattern_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TimingPointInJourneyPattern_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TimingPointInJourneyPattern_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.StopPointInJourneyPattern_UniqueBy_Id_Version">
    <sch:rule context="netex:StopPointInJourneyPattern">
      <sch:assert id="XSD.unique.StopPointInJourneyPattern_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('StopPointInJourneyPattern_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">StopPointInJourneyPattern_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.StopPointInJourneyPattern_AnyVersionedKey">
    <sch:rule context="netex:StopPointInJourneyPattern">
      <sch:assert id="XSD.key.StopPointInJourneyPattern_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('StopPointInJourneyPattern_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">StopPointInJourneyPattern_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.StopPointInJourneyPattern_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">StopPointInJourneyPattern_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.LinkInJourneyPattern_UniqueBy_Id_Version">
    <sch:rule context="netex:LinkInJourneyPattern | netex:ServiceLinkInJourneyPattern">
      <sch:assert id="XSD.unique.LinkInJourneyPattern_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LinkInJourneyPattern_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">LinkInJourneyPattern_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.LinkInJourneyPattern_AnyVersionedKey">
    <sch:rule context="netex:LinkInJourneyPattern | netex:TimingLinkInJourneyPattern | netex:ServiceLinkInJourneyPattern">
      <sch:assert id="XSD.key.LinkInJourneyPattern_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LinkInJourneyPattern_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">LinkInJourneyPattern_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.LinkInJourneyPattern_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">LinkInJourneyPattern_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ServiceLinkInJourneyPattern_UniqueBy_Id_Version">
    <sch:rule context="netex:ServiceLinkInJourneyPattern">
      <sch:assert id="XSD.unique.ServiceLinkInJourneyPattern_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServiceLinkInJourneyPattern_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ServiceLinkInJourneyPattern_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ServiceLinkInJourneyPattern_AnyVersionedKey">
    <sch:rule context="netex:ServiceLinkInJourneyPattern">
      <sch:assert id="XSD.key.ServiceLinkInJourneyPattern_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServiceLinkInJourneyPattern_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ServiceLinkInJourneyPattern_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ServiceLinkInJourneyPattern_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ServiceLinkInJourneyPattern_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TimingLinkInJourneyPattern_UniqueBy_Id_Version">
    <sch:rule context="netex:TimingLinkInJourneyPattern">
      <sch:assert id="XSD.unique.TimingLinkInJourneyPattern_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TimingLinkInJourneyPattern_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TimingLinkInJourneyPattern_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TimingLinkInJourneyPattern_AnyVersionedKey">
    <sch:rule context="netex:TimingLinkInJourneyPattern">
      <sch:assert id="XSD.key.TimingLinkInJourneyPattern_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TimingLinkInJourneyPattern_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TimingLinkInJourneyPattern_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TimingLinkInJourneyPattern_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TimingLinkInJourneyPattern_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TypeOfJourneyPattern_UniqueBy_Id_Version">
    <sch:rule context="netex:TypeOfJourneyPattern">
      <sch:assert id="XSD.unique.TypeOfJourneyPattern_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfJourneyPattern_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfJourneyPattern_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TypeOfJourneyPattern_AnyVersionedKey">
    <sch:rule context="netex:TypeOfJourneyPattern">
      <sch:assert id="XSD.key.TypeOfJourneyPattern_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfJourneyPattern_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfJourneyPattern_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TypeOfJourneyPattern_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TypeOfJourneyPattern_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.JourneyPatternRunTime_UniqueBy_Id_Version">
    <sch:rule context="netex:JourneyPatternRunTime">
      <sch:assert id="XSD.unique.JourneyPatternRunTime_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyPatternRunTime_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">JourneyPatternRunTime_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.JourneyPatternRunTime_AnyVersionedKey">
    <sch:rule context="netex:JourneyPatternRunTime">
      <sch:assert id="XSD.key.JourneyPatternRunTime_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyPatternRunTime_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">JourneyPatternRunTime_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.JourneyPatternRunTime_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">JourneyPatternRunTime_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.JourneyPatternWaitTime_UniqueBy_Id_Version">
    <sch:rule context="netex:JourneyPatternWaitTime">
      <sch:assert id="XSD.unique.JourneyPatternWaitTime_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyPatternWaitTime_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">JourneyPatternWaitTime_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.JourneyPatternWaitTime_AnyVersionedKey">
    <sch:rule context="netex:JourneyPatternWaitTime">
      <sch:assert id="XSD.key.JourneyPatternWaitTime_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyPatternWaitTime_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">JourneyPatternWaitTime_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.JourneyPatternWaitTime_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">JourneyPatternWaitTime_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.JourneyPatternLayover_UniqueBy_Id_Version">
    <sch:rule context="netex:JourneyPatternLayover">
      <sch:assert id="XSD.unique.JourneyPatternLayover_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyPatternLayover_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">JourneyPatternLayover_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.JourneyPatternLayover_AnyVersionedKey">
    <sch:rule context="netex:JourneyPatternLayover">
      <sch:assert id="XSD.key.JourneyPatternLayover_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyPatternLayover_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">JourneyPatternLayover_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.JourneyPatternLayover_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">JourneyPatternLayover_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ServicePattern_UniqueBy_Id_Version">
    <sch:rule context="netex:ServicePattern | netex:DeadRunPattern">
      <sch:assert id="XSD.unique.ServicePattern_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServicePattern_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ServicePattern_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ServicePattern_AnyVersionedKey">
    <sch:rule context="netex:ServicePattern | netex:DeadRunPattern">
      <sch:assert id="XSD.key.ServicePattern_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServicePattern_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ServicePattern_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ServicePattern_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ServicePattern_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TimeDemandType_UniqueBy_Id_Version">
    <sch:rule context="netex:TimeDemandType">
      <sch:assert id="XSD.unique.TimeDemandType_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TimeDemandType_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TimeDemandType_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TimeDemandType_AnyVersionedKey">
    <sch:rule context="netex:TimeDemandType">
      <sch:assert id="XSD.key.TimeDemandType_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TimeDemandType_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TimeDemandType_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TimeDemandType_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TimeDemandType_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TimeDemandTypeAssignment_UniqueBy_Id_Version">
    <sch:rule context="netex:TimeDemandTypeAssignment">
      <sch:assert id="XSD.unique.TimeDemandTypeAssignment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TimeDemandTypeAssignment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TimeDemandTypeAssignment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TimeDemandTypeAssignment_AnyVersionedKey">
    <sch:rule context="netex:TimeDemandTypeAssignment">
      <sch:assert id="XSD.key.TimeDemandTypeAssignment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TimeDemandTypeAssignment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TimeDemandTypeAssignment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TimeDemandTypeAssignment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TimeDemandTypeAssignment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TimeDemandProfile_UniqueBy_Id_Version">
    <sch:rule context="netex:TimeDemandProfile">
      <sch:assert id="XSD.unique.TimeDemandProfile_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TimeDemandProfile_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TimeDemandProfile_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TimeDemandProfile_AnyVersionedKey">
    <sch:rule context="netex:TimeDemandProfile">
      <sch:assert id="XSD.key.TimeDemandProfile_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TimeDemandProfile_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TimeDemandProfile_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TimeDemandProfile_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TimeDemandProfile_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.JourneyRunTime_UniqueBy_Id_Version">
    <sch:rule context="netex:JourneyRunTime">
      <sch:assert id="XSD.unique.JourneyRunTime_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyRunTime_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">JourneyRunTime_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.JourneyRunTime_AnyVersionedKey">
    <sch:rule context="netex:JourneyRunTime">
      <sch:assert id="XSD.key.JourneyRunTime_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyRunTime_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">JourneyRunTime_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.JourneyRunTime_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">JourneyRunTime_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.PassengerInformationEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:PassengerInformationEquipment">
      <sch:assert id="XSD.unique.PassengerInformationEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PassengerInformationEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">PassengerInformationEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.PassengerInformationEquipment_AnyVersionedKey">
    <sch:rule context="netex:PassengerInformationEquipment">
      <sch:assert id="XSD.key.PassengerInformationEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('PassengerInformationEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">PassengerInformationEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.PassengerInformationEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">PassengerInformationEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TypeOfPassengerInformationEquipment_UniqueBy_Id_Version">
    <sch:rule context="netex:TypeOfPassengerInformationEquipment">
      <sch:assert id="XSD.unique.TypeOfPassengerInformationEquipment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfPassengerInformationEquipment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfPassengerInformationEquipment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TypeOfPassengerInformationEquipment_AnyVersionedKey">
    <sch:rule context="netex:TypeOfPassengerInformationEquipment">
      <sch:assert id="XSD.key.TypeOfPassengerInformationEquipment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfPassengerInformationEquipment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfPassengerInformationEquipment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TypeOfPassengerInformationEquipment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TypeOfPassengerInformationEquipment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.LogicalDisplay_UniqueBy_Id_Version">
    <sch:rule context="netex:LogicalDisplay">
      <sch:assert id="XSD.unique.LogicalDisplay_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LogicalDisplay_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">LogicalDisplay_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.LogicalDisplay_AnyVersionedKey">
    <sch:rule context="netex:LogicalDisplay">
      <sch:assert id="XSD.key.LogicalDisplay_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('LogicalDisplay_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">LogicalDisplay_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.LogicalDisplay_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">LogicalDisplay_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.DisplayAssignment_UniqueBy_Id_Version">
    <sch:rule context="netex:DisplayAssignment">
      <sch:assert id="XSD.unique.DisplayAssignment_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DisplayAssignment_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">DisplayAssignment_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.DisplayAssignment_AnyVersionedKey">
    <sch:rule context="netex:DisplayAssignment">
      <sch:assert id="XSD.key.DisplayAssignment_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DisplayAssignment_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">DisplayAssignment_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.DisplayAssignment_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">DisplayAssignment_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Journey_UniqueBy_Id_Version">
    <sch:rule context="netex:Journey">
      <sch:assert id="XSD.unique.Journey_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Journey_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Journey_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.VehicleJourney_UniqueBy_Id_Version">
    <sch:rule context="netex:VehicleJourney">
      <sch:assert id="XSD.unique.VehicleJourney_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('VehicleJourney_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">VehicleJourney_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ServiceJourney_UniqueBy_Id_Version">
    <sch:rule context="netex:ServiceJourney">
      <sch:assert id="XSD.unique.ServiceJourney_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServiceJourney_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ServiceJourney_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TemplateVehicleourney_UniqueBy_Id_Version">
    <sch:rule context="netex:TemplateVehicleJourney">
      <sch:assert id="XSD.unique.TemplateVehicleourney_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TemplateVehicleourney_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TemplateVehicleourney_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.DeadRun_UniqueBy_Id_Version">
    <sch:rule context="netex:DeadRun">
      <sch:assert id="XSD.unique.DeadRun_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DeadRun_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">DeadRun_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Journey_AnyVersionedKey">
    <sch:rule context="netex:ServiceJourney | netex:VehicleJourney | netex:DeadRun | netex:SpecialService | netex:TemplateServiceJourney | netex:DatedServiceJourney">
      <sch:assert id="XSD.key.Journey_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Journey_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Journey_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Journey_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Journey_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TypeOfService_UniqueBy_Id_Version">
    <sch:rule context="netex:TypeOfService">
      <sch:assert id="XSD.unique.TypeOfService_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfService_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfService_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TypeOfService_AnyVersionedKey">
    <sch:rule context="netex:TypeOfService">
      <sch:assert id="XSD.key.TypeOfService_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfService_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfService_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TypeOfService_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TypeOfService_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TypeOfProductCategory_UniqueBy_Id_Version">
    <sch:rule context="netex:TypeOfProductCategory">
      <sch:assert id="XSD.unique.TypeOfProductCategory_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfProductCategory_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfProductCategory_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TypeOfProductCategory_AnyVersionedKey">
    <sch:rule context="netex:TypeOfProductCategory">
      <sch:assert id="XSD.key.TypeOfProductCategory_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TypeOfProductCategory_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TypeOfProductCategory_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TypeOfProductCategory_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TypeOfProductCategory_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TrainNumber_UniqueBy_Id_Version">
    <sch:rule context="netex:TrainNumber">
      <sch:assert id="XSD.unique.TrainNumber_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TrainNumber_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TrainNumber_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TrainNumber_AnyVersionedKey">
    <sch:rule context="netex:TrainNumber">
      <sch:assert id="XSD.key.TrainNumber_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TrainNumber_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TrainNumber_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TrainNumber_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TrainNumber_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Call_UniqueBy_Id_Version">
    <sch:rule context="netex:Call">
      <sch:assert id="XSD.unique.Call_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(././@id) and exists(././@version)) or count(key('Call_UniqueBy_Id_Version', string-join((string(././@id), string(././@version)), '|'))) = 1">Call_UniqueBy_Id_Version: <sch:name/> met (././@id, ././@version) = (<sch:value-of select="string-join((string(././@id), string(././@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Call_AnyVersionedKey">
    <sch:rule context="netex:Call">
      <sch:assert id="XSD.key.Call_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(././@id) and exists(././@version)) or count(key('Call_AnyVersionedKey', string-join((string(././@id), string(././@version)), '|'))) = 1">Call_AnyVersionedKey: <sch:name/> met (././@id, ././@version) = (<sch:value-of select="string-join((string(././@id), string(././@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Call_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(././@id) and exists(././@version)">Call_AnyVersionedKey: <sch:name/> mist een sleutelveld (././@id, ././@version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.GroupOfServices_UniqueBy_Id_Version">
    <sch:rule context="netex:GroupOfServices">
      <sch:assert id="XSD.unique.GroupOfServices_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GroupOfServices_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">GroupOfServices_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.GroupOfServices_AnyVersionedKey">
    <sch:rule context="netex:GroupOfServices">
      <sch:assert id="XSD.key.GroupOfServices_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GroupOfServices_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">GroupOfServices_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.GroupOfServices_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">GroupOfServices_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.GroupOfServicesMember_UniqueBy_Id_Version">
    <sch:rule context="netex:GroupOfServicesMember">
      <sch:assert id="XSD.unique.GroupOfServicesMember_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GroupOfServicesMember_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">GroupOfServicesMember_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.GroupOfServicesMember_AnyVersionedKey">
    <sch:rule context="netex:GroupOfServicesMember">
      <sch:assert id="XSD.key.GroupOfServicesMember_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('GroupOfServicesMember_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">GroupOfServicesMember_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.GroupOfServicesMember_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">GroupOfServicesMember_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.JourneyFrequencyGroup_UniqueBy_Id_Version">
    <sch:rule context="netex:JourneyFrequencyGroup">
      <sch:assert id="XSD.unique.JourneyFrequencyGroup_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyFrequencyGroup_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">JourneyFrequencyGroup_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.JourneyFrequencyGroup_AnyVersionedKey">
    <sch:rule context="netex:HeadwayJourneyGroup">
      <sch:assert id="XSD.key.JourneyFrequencyGroup_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyFrequencyGroup_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">JourneyFrequencyGroup_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.JourneyFrequencyGroup_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">JourneyFrequencyGroup_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.HeadwayJourneyGroup_UniqueBy_Id_Version">
    <sch:rule context="netex:HeadwayJourneyGroup">
      <sch:assert id="XSD.unique.HeadwayJourneyGroup_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('HeadwayJourneyGroup_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">HeadwayJourneyGroup_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.HeadwayJourneyGroup_AnyVersionedKey">
    <sch:rule context="netex:HeadwayJourneyGroup">
      <sch:assert id="XSD.key.HeadwayJourneyGroup_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('HeadwayJourneyGroup_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">HeadwayJourneyGroup_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.HeadwayJourneyGroup_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">HeadwayJourneyGroup_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.RhythmicalJourneyGroup_UniqueBy_Id_Version">
    <sch:rule context="netex:RhythmicalJourneyGroup">
      <sch:assert id="XSD.unique.RhythmicalJourneyGroup_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RhythmicalJourneyGroup_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">RhythmicalJourneyGroup_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.RhythmicalJourneyGroup_AnyVersionedKey">
    <sch:rule context="netex:RhythmicalJourneyGroup">
      <sch:assert id="XSD.key.RhythmicalJourneyGroup_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('RhythmicalJourneyGroup_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">RhythmicalJourneyGroup_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.RhythmicalJourneyGroup_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">RhythmicalJourneyGroup_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.JourneyPart_UniqueBy_Id_Version">
    <sch:rule context="netex:JourneyPart">
      <sch:assert id="XSD.unique.JourneyPart_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyPart_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">JourneyPart_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.JourneyPart_AnyVersionedKey">
    <sch:rule context="netex:JourneyPart">
      <sch:assert id="XSD.key.JourneyPart_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyPart_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">JourneyPart_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.JourneyPart_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">JourneyPart_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.JourneyPartPosition_UniqueBy_Id_Version">
    <sch:rule context="netex:JourneyPartPosition">
      <sch:assert id="XSD.unique.JourneyPartPosition_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyPartPosition_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">JourneyPartPosition_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.JourneyPartPosition_AnyVersionedKey">
    <sch:rule context="netex:JourneyPartPosition">
      <sch:assert id="XSD.key.JourneyPartPosition_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyPartPosition_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">JourneyPartPosition_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.JourneyPartPosition_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">JourneyPartPosition_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.CoupledJourney_UniqueBy_Id_Version">
    <sch:rule context="netex:CoupledJourney">
      <sch:assert id="XSD.unique.CoupledJourney_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CoupledJourney_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">CoupledJourney_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.CoupledJourney_AnyVersionedKey">
    <sch:rule context="netex:CoupledJourney">
      <sch:assert id="XSD.key.CoupledJourney_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CoupledJourney_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">CoupledJourney_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.CoupledJourney_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">CoupledJourney_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.JourneyPartCouple_UniqueBy_Id_Version">
    <sch:rule context="netex:JourneyPartCouple">
      <sch:assert id="XSD.unique.JourneyPartCouple_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyPartCouple_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">JourneyPartCouple_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.JourneyPartCouple_AnyVersionedKey">
    <sch:rule context="netex:JourneyPartCouple">
      <sch:assert id="XSD.key.JourneyPartCouple_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyPartCouple_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">JourneyPartCouple_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.JourneyPartCouple_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">JourneyPartCouple_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.JourneyMeeting_UniqueBy_Id_Version">
    <sch:rule context="netex:JourneyMeeting">
      <sch:assert id="XSD.unique.JourneyMeeting_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyMeeting_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">JourneyMeeting_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.JourneyMeeting_AnyVersionedKey">
    <sch:rule context="netex:JourneyMeeting">
      <sch:assert id="XSD.key.JourneyMeeting_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyMeeting_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">JourneyMeeting_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.JourneyMeeting_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">JourneyMeeting_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.JourneyAccounting_UniqueBy_Id_Version">
    <sch:rule context="netex:JourneyAccounting">
      <sch:assert id="XSD.unique.JourneyAccounting_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyAccounting_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">JourneyAccounting_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.JourneyAccounting_AnyVersionedKey">
    <sch:rule context="netex:JourneyAccounting">
      <sch:assert id="XSD.key.JourneyAccounting_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('JourneyAccounting_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">JourneyAccounting_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.JourneyAccounting_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">JourneyAccounting_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.DefaultInterchange_UniqueBy_Id_Version">
    <sch:rule context="netex:DefaultInterchange">
      <sch:assert id="XSD.unique.DefaultInterchange_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DefaultInterchange_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">DefaultInterchange_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.DefaultInterchange_AnyVersionedKey">
    <sch:rule context="netex:DefaultInterchange">
      <sch:assert id="XSD.key.DefaultInterchange_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DefaultInterchange_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">DefaultInterchange_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.DefaultInterchange_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">DefaultInterchange_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ServiceJourneyInterchange_UniqueBy_Id_Version">
    <sch:rule context="netex:ServiceJourneyInterchange">
      <sch:assert id="XSD.unique.ServiceJourneyInterchange_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServiceJourneyInterchange_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ServiceJourneyInterchange_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ServiceJourneyInterchange_AnyVersionedKey">
    <sch:rule context="netex:ServiceJourneyInterchange">
      <sch:assert id="XSD.key.ServiceJourneyInterchange_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServiceJourneyInterchange_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ServiceJourneyInterchange_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ServiceJourneyInterchange_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ServiceJourneyInterchange_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ServiceJourneyPatternInterchange_UniqueBy_Id_Version">
    <sch:rule context="netex:ServiceJourneyPatternInterchange">
      <sch:assert id="XSD.unique.ServiceJourneyPatternInterchange_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServiceJourneyPatternInterchange_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ServiceJourneyPatternInterchange_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ServiceJourneyPatternInterchange_AnyVersionedKey">
    <sch:rule context="netex:ServiceJourneyPatternInterchange">
      <sch:assert id="XSD.key.ServiceJourneyPatternInterchange_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServiceJourneyPatternInterchange_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ServiceJourneyPatternInterchange_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ServiceJourneyPatternInterchange_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ServiceJourneyPatternInterchange_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.SpecialService_UniqueBy_Id_Version">
    <sch:rule context="netex:SpecialService">
      <sch:assert id="XSD.unique.SpecialService_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('SpecialService_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">SpecialService_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.SpecialService_AnyVersionedKey">
    <sch:rule context="netex:SpecialService">
      <sch:assert id="XSD.key.SpecialService_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('SpecialService_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">SpecialService_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.SpecialService_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">SpecialService_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.DatedSpecialService_UniqueBy_Id_Version">
    <sch:rule context="netex:DatedSpecialService">
      <sch:assert id="XSD.unique.DatedSpecialService_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DatedSpecialService_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">DatedSpecialService_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.DatedSpecialService_AnyVersionedKey">
    <sch:rule context="netex:DatedSpecialService">
      <sch:assert id="XSD.key.DatedSpecialService_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DatedSpecialService_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">DatedSpecialService_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.DatedSpecialService_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">DatedSpecialService_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ServiceFacilitySet_UniqueBy_Id_Version">
    <sch:rule context="netex:ServiceFacilitySet">
      <sch:assert id="XSD.unique.ServiceFacilitySet_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServiceFacilitySet_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ServiceFacilitySet_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ServiceFacilitySet_AnyVersionedKey">
    <sch:rule context="netex:ServiceFacilitySet">
      <sch:assert id="XSD.key.ServiceFacilitySet_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ServiceFacilitySet_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ServiceFacilitySet_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ServiceFacilitySet_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ServiceFacilitySet_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Accommodation_UniqueBy_Id_Version">
    <sch:rule context="netex:Accommodation">
      <sch:assert id="XSD.unique.Accommodation_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Accommodation_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Accommodation_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Accommodation_AnyVersionedKey">
    <sch:rule context="netex:Accommodation">
      <sch:assert id="XSD.key.Accommodation_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Accommodation_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Accommodation_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Accommodation_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Accommodation_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.OnboardStay_UniqueBy_Id_Version">
    <sch:rule context="netex:OnboardStay">
      <sch:assert id="XSD.unique.OnboardStay_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('OnboardStay_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">OnboardStay_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.OnboardStay_AnyVersionedKey">
    <sch:rule context="netex:OnboardStay">
      <sch:assert id="XSD.key.OnboardStay_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('OnboardStay_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">OnboardStay_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.OnboardStay_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">OnboardStay_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.SiteFacilitySet_UniqueBy_Id_Version">
    <sch:rule context="netex:SiteFacilitySet">
      <sch:assert id="XSD.unique.SiteFacilitySet_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('SiteFacilitySet_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">SiteFacilitySet_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.SiteFacilitySet_AnyVersionedKey">
    <sch:rule context="netex:SiteFacilitySet">
      <sch:assert id="XSD.key.SiteFacilitySet_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('SiteFacilitySet_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">SiteFacilitySet_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.SiteFacilitySet_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">SiteFacilitySet_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.Block_UniqueBy_Id_Version">
    <sch:rule context="netex:Block">
      <sch:assert id="XSD.unique.Block_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Block_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">Block_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.Block_AnyVersionedKey">
    <sch:rule context="netex:Block | netex:TrainBlock | netex:CompoundBlock">
      <sch:assert id="XSD.key.Block_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('Block_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">Block_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.Block_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">Block_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.CompoundBlock_UniqueBy_Id_Version">
    <sch:rule context="netex:CompoundBlock">
      <sch:assert id="XSD.unique.CompoundBlock_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CompoundBlock_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">CompoundBlock_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.CompoundBlock_AnyVersionedKey">
    <sch:rule context="netex:CompoundBlock">
      <sch:assert id="XSD.key.CompoundBlock_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CompoundBlock_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">CompoundBlock_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.CompoundBlock_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">CompoundBlock_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TrainBlock_UniqueBy_Id_Version">
    <sch:rule context="netex:TrainBlock">
      <sch:assert id="XSD.unique.TrainBlock_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TrainBlock_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TrainBlock_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TrainBlock_AnyVersionedKey">
    <sch:rule context="netex:TrainBlock | netex:CompoundBlock">
      <sch:assert id="XSD.key.TrainBlock_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TrainBlock_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TrainBlock_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TrainBlock_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TrainBlock_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.BlockPart_UniqueBy_Id_Version">
    <sch:rule context="netex:BlockPart">
      <sch:assert id="XSD.unique.BlockPart_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('BlockPart_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">BlockPart_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.BlockPart_AnyVersionedKey">
    <sch:rule context="netex:BlockPart | netex:TrainBlockPart">
      <sch:assert id="XSD.key.BlockPart_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('BlockPart_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">BlockPart_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.BlockPart_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">BlockPart_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.TrainBlockPart_UniqueBy_Id_Version">
    <sch:rule context="netex:TrainBlockPart">
      <sch:assert id="XSD.unique.TrainBlockPart_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TrainBlockPart_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">TrainBlockPart_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.TrainBlockPart_AnyVersionedKey">
    <sch:rule context="netex:TrainBlockPart">
      <sch:assert id="XSD.key.TrainBlockPart_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('TrainBlockPart_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">TrainBlockPart_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.TrainBlockPart_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">TrainBlockPart_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.CourseOfJourneys_UniqueBy_Id_Version">
    <sch:rule context="netex:CourseOfJourneys">
      <sch:assert id="XSD.unique.CourseOfJourneys_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CourseOfJourneys_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">CourseOfJourneys_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.CourseOfJourneys_AnyVersionedKey">
    <sch:rule context="netex:CourseOfJourneys">
      <sch:assert id="XSD.key.CourseOfJourneys_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('CourseOfJourneys_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">CourseOfJourneys_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.CourseOfJourneys_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">CourseOfJourneys_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.ReliefOpportunity_UniqueBy_Id_Version">
    <sch:rule context="netex:ReliefOpportunity">
      <sch:assert id="XSD.unique.ReliefOpportunity_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ReliefOpportunity_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">ReliefOpportunity_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.ReliefOpportunity_AnyVersionedKey">
    <sch:rule context="netex:ReliefOpportunity">
      <sch:assert id="XSD.key.ReliefOpportunity_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('ReliefOpportunity_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">ReliefOpportunity_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.ReliefOpportunity_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">ReliefOpportunity_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.VehicleService_UniqueBy_Id_Version">
    <sch:rule context="netex:VehicleService">
      <sch:assert id="XSD.unique.VehicleService_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('VehicleService_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">VehicleService_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.VehicleService_AnyVersionedKey">
    <sch:rule context="netex:VehicleService">
      <sch:assert id="XSD.key.VehicleService_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('VehicleService_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">VehicleService_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.VehicleService_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">VehicleService_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.VehicleServicePart_UniqueBy_Id_Version">
    <sch:rule context="netex:VehicleServicePart">
      <sch:assert id="XSD.unique.VehicleServicePart_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('VehicleServicePart_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">VehicleServicePart_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.VehicleServicePart_AnyVersionedKey">
    <sch:rule context="netex:VehicleServicePart">
      <sch:assert id="XSD.key.VehicleServicePart_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('VehicleServicePart_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">VehicleServicePart_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.VehicleServicePart_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">VehicleServicePart_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.DutyPart_UniqueBy_Id_Version">
    <sch:rule context="netex:DutyPart">
      <sch:assert id="XSD.unique.DutyPart_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DutyPart_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">DutyPart_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.DutyPart_AnyVersionedKey">
    <sch:rule context="netex:DutyPart">
      <sch:assert id="XSD.key.DutyPart_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DutyPart_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">DutyPart_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.DutyPart_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">DutyPart_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.AccountableElementPart_UniqueBy_Id_Version">
    <sch:rule context="netex:AccountableElementPart">
      <sch:assert id="XSD.unique.AccountableElementPart_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('AccountableElementPart_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">AccountableElementPart_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.AccountableElementPart_AnyVersionedKey">
    <sch:rule context="netex:AccountableElementPart">
      <sch:assert id="XSD.key.AccountableElementPart_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('AccountableElementPart_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">AccountableElementPart_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.AccountableElementPart_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">AccountableElementPart_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.AccountableElement_UniqueBy_Id_Version">
    <sch:rule context="netex:AccountableElement">
      <sch:assert id="XSD.unique.AccountableElement_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('AccountableElement_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">AccountableElement_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.AccountableElement_AnyVersionedKey">
    <sch:rule context="netex:AccountableElement">
      <sch:assert id="XSD.key.AccountableElement_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('AccountableElement_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">AccountableElement_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.AccountableElement_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">AccountableElement_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.DriverTrip_UniqueBy_Id_Version">
    <sch:rule context="netex:DriverTrip">
      <sch:assert id="XSD.unique.DriverTrip_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DriverTrip_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">DriverTrip_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.DriverTrip_AnyVersionedKey">
    <sch:rule context="netex:DriverTrip">
      <sch:assert id="XSD.key.DriverTrip_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DriverTrip_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">DriverTrip_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.DriverTrip_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">DriverTrip_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.unique.DriverTripTime_UniqueBy_Id_Version">
    <sch:rule context="netex:DriverTripTime">
      <sch:assert id="XSD.unique.DriverTripTime_UniqueBy_Id_Version" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DriverTripTime_UniqueBy_Id_Version', string-join((string(@id), string(@version)), '|'))) = 1">DriverTripTime_UniqueBy_Id_Version: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern id="XSD.key.DriverTripTime_AnyVersionedKey">
    <sch:rule context="netex:DriverTripTime">
      <sch:assert id="XSD.key.DriverTripTime_AnyVersionedKey" diagnostics="opl.uniek" test="not(exists(@id) and exists(@version)) or count(key('DriverTripTime_AnyVersionedKey', string-join((string(@id), string(@version)), '|'))) = 1">DriverTripTime_AnyVersionedKey: <sch:name/> met (@id, @version) = (<sch:value-of select="string-join((string(@id), string(@version)), '|')"/>) komt meer dan eens voor</sch:assert>
      <sch:assert id="XSD.key.DriverTripTime_AnyVersionedKey.velden" diagnostics="opl.velden" test="exists(@id) and exists(@version)">DriverTripTime_AnyVersionedKey: <sch:name/> mist een sleutelveld (@id, @version)</sch:assert>
    </sch:rule>
  </sch:pattern>
</sch:schema>
