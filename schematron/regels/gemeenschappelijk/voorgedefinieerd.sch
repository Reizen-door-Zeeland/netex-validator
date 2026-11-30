<?xml version="1.0" encoding="UTF-8"?>
<!-- voorgedefinieerde waarden (BISON, DOVA). Variabelen en sleutels staan in _basis.sch. -->
<sch:pattern id="NL.regels.voorgedefinieerd" xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <sch:rule context="netex:CompositeFrame[exists(netex:TypeOfFrameRef[ends-with(@ref, ':NL_TT_BASELINE')])]//netex:Authority | netex:CompositeFrame[exists(netex:TypeOfFrameRef[ends-with(@ref, ':NL_TT_BASELINE')])]//netex:TypeOfService | netex:CompositeFrame[exists(netex:TypeOfFrameRef[ends-with(@ref, ':NL_TT_BASELINE')])]//netex:TypeOfActivation | netex:CompositeFrame[exists(netex:TypeOfFrameRef[ends-with(@ref, ':NL_TT_BASELINE')])]//netex:TypeOfEquipment | netex:CompositeFrame[exists(netex:TypeOfFrameRef[ends-with(@ref, ':NL_TT_BASELINE')])]//netex:Codespace">
    <sch:assert id="NL.voorgedefinieerd.centraal" diagnostics="NL.voorgedefinieerd.centraal" role="ERROR" test="exists(key('el', @id, $centraal))"><sch:name/> <sch:value-of select="concat(' ', @id)"/> is in het baseline-frame gedefinieerd, maar komt niet voor in de centrale lijsten (BISON, DOVA); alleen voorgedefinieerde waarden zijn toegestaan</sch:assert>
  </sch:rule>
</sch:pattern>
