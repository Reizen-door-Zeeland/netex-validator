<?xml version="1.0" encoding="UTF-8"?>
<!-- frames in het baseline-frame. Variabelen en sleutels staan in _basis.sch. -->
<sch:pattern id="NL.regels.frames" xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <sch:rule context="netex:CompositeFrame[exists(netex:TypeOfFrameRef[ends-with(@ref, ':NL_TT_BASELINE')])]">
    <sch:assert id="NL.frames.ResourceFrame" diagnostics="NL.frames.ResourceFrame" role="WARNING" test="count(netex:frames/netex:ResourceFrame) = 1">het baseline-frame moet precies 1 ResourceFrame bevatten, gevonden: <sch:value-of select="count(netex:frames/netex:ResourceFrame)"/></sch:assert>
    <sch:assert id="NL.frames.ServiceFrame" diagnostics="NL.frames.ServiceFrame" role="WARNING" test="count(netex:frames/netex:ServiceFrame) = 1">het baseline-frame moet precies 1 ServiceFrame bevatten, gevonden: <sch:value-of select="count(netex:frames/netex:ServiceFrame)"/></sch:assert>
    <sch:assert id="NL.frames.ServiceCalendarFrame" diagnostics="NL.frames.ServiceCalendarFrame" role="WARNING" test="$flex or count(netex:frames/netex:ServiceCalendarFrame) = 1">het baseline-frame moet precies 1 ServiceCalendarFrame bevatten, gevonden: <sch:value-of select="count(netex:frames/netex:ServiceCalendarFrame)"/></sch:assert>
    <sch:assert id="NL.frames.TimetableFrame" diagnostics="NL.frames.TimetableFrame" role="WARNING" test="count(netex:frames/netex:TimetableFrame) >= 1">het baseline-frame moet minstens 1 TimetableFrame bevatten</sch:assert>
    <sch:assert id="NL.frames.InfrastructureFrame" diagnostics="NL.frames.InfrastructureFrame" role="WARNING" test="count(netex:frames/netex:InfrastructureFrame) &lt;= 1">het baseline-frame mag hoogstens 1 InfrastructureFrame bevatten, gevonden: <sch:value-of select="count(netex:frames/netex:InfrastructureFrame)"/></sch:assert>
    <sch:assert id="NL.frames.VehicleScheduleFrame" diagnostics="NL.frames.VehicleScheduleFrame" role="WARNING" test="count(netex:frames/netex:VehicleScheduleFrame) &lt;= 1">het baseline-frame mag hoogstens 1 VehicleScheduleFrame bevatten, gevonden: <sch:value-of select="count(netex:frames/netex:VehicleScheduleFrame)"/></sch:assert>
    <sch:assert id="NL.frames.GeneralFrame" diagnostics="NL.frames.GeneralFrame" role="WARNING" test="empty(netex:frames/netex:GeneralFrame)">een baseline-frame mag geen GeneralFrame bevatten (<sch:value-of select="netex:frames/netex:GeneralFrame[1]/@id"/>)</sch:assert>
  </sch:rule>
</sch:pattern>
