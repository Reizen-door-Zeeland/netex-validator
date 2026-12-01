<?xml version="1.0" encoding="UTF-8"?>
<!-- Eigen samenhangregels voor de velden die het concept 9.4.1 aan de flexlijn toevoegt (afstanden, ov-toets) en voor de
     toegankelijkheidsvelden. Structuur en toegestane waarden volgen al uit de XSD (generated/); hier staat wat de XSD niet kan uitdrukken.
     FlexibleLineType staat sinds het flexdocument van 27 november 2026 niet meer in het profiel; daar is geen regel meer voor.
     Variabelen en sleutels staan in _basis.sch, de oplossingen in _oplossingen.sch. -->
<sch:pattern id="NL941.lijnparameters" xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <sch:rule context="netex:Line/netex:Extensions">
    <sch:let name="min" value="number((netex:MinimumTravelDistance)[1])"/>
    <sch:let name="max" value="number((netex:MaximumTravelDistance)[1])"/>
    <sch:let name="factoren" value="netex:MinimumPublicTransportTravelTimeDifferenceFactor"/>
    <sch:let name="factor" value="number(($factoren)[1])"/>
    <sch:let name="venster" value="normalize-space((netex:NoPublicTransportWindow)[1])"/>
    <sch:let name="verschil" value="normalize-space((netex:MinimumPublicTransportTravelTimeDifferenceAbsolute)[1])"/>
    <sch:assert id="NL941.afstand.volgorde" diagnostics="NL941.afstand.volgorde" role="ERROR" test="empty(netex:MinimumTravelDistance) or empty(netex:MaximumTravelDistance) or $min lt $max">Line <sch:value-of select="../@id"/>: de minimale reisafstand (<sch:value-of select="netex:MinimumTravelDistance"/> m) is niet kleiner dan de maximale (<sch:value-of select="netex:MaximumTravelDistance"/> m); er is dan geen reis mogelijk</sch:assert>
    <sch:assert id="NL941.afstand.positief" diagnostics="NL941.afstand.positief" role="ERROR" test="every $d in (netex:MinimumTravelDistance, netex:MaximumTravelDistance) satisfies number($d) gt 0">Line <sch:value-of select="../@id"/>: een reisafstand in Extensions is geen getal groter dan 0</sch:assert>
    <sch:assert id="NL941.ovtoets.factor" diagnostics="NL941.ovtoets.factor" role="WARNING" test="empty($factoren) or $factor gt 1">Line <sch:value-of select="../@id"/>: de factor van de ov-toets is <sch:value-of select="$factoren[1]"/>; bij 1 of lager sluit de toets niets uit</sch:assert>
    <sch:assert id="NL941.ovtoets.verschil" diagnostics="NL941.ovtoets.verschil" role="WARNING" test="$verschil = '' or ($verschil castable as xs:dayTimeDuration and xs:dayTimeDuration($verschil) gt xs:dayTimeDuration('PT0S'))">Line <sch:value-of select="../@id"/>: het minimale tijdsverschil met het ov (<sch:value-of select="$verschil"/>) is geen duur groter dan nul</sch:assert>
    <sch:assert id="NL941.ovtoets.venster" diagnostics="NL941.ovtoets.venster" role="WARNING" test="$venster = '' or ($venster castable as xs:dayTimeDuration and xs:dayTimeDuration($venster) gt xs:dayTimeDuration('PT0S') and xs:dayTimeDuration($venster) le xs:dayTimeDuration('PT24H'))">Line <sch:value-of select="../@id"/>: het venster zonder ov (<sch:value-of select="$venster"/>) is geen duur tussen nul en 24 uur</sch:assert>
  </sch:rule>
  <sch:rule context="netex:AccessibilityAssessment[netex:limitations]">
    <sch:let name="mia" value="normalize-space((netex:MobilityImpairedAccess)[1])"/>
    <sch:let name="rol" value="netex:limitations/netex:AccessibilityLimitation/netex:WheelchairAccess/normalize-space(.)"/>
    <sch:assert id="NL941.toegang.tegenstrijdig" diagnostics="NL941.toegang.tegenstrijdig" role="WARNING" test="not($mia = 'false' and $rol = 'true') and not($mia = 'true' and exists($rol) and (every $r in $rol satisfies $r = 'false'))">AccessibilityAssessment <sch:value-of select="@id"/>: MobilityImpairedAccess (<sch:value-of select="$mia"/>) en WheelchairAccess (<sch:value-of select="string-join($rol, ', ')"/>) spreken elkaar tegen</sch:assert>
  </sch:rule>
  <sch:rule context="netex:VehicleType[netex:HasHoist]">
    <sch:assert id="NL941.lift.tegenstrijdig" diagnostics="NL941.lift.tegenstrijdig" role="WARNING" test="not(normalize-space((netex:HasHoist)[1]) = ('true', '1') and normalize-space((netex:HasLiftOrRamp)[1]) = ('false', '0'))">VehicleType <sch:value-of select="@id"/> heeft een rolstoellift (HasHoist) maar HasLiftOrRamp staat op false</sch:assert>
  </sch:rule>
</sch:pattern>
