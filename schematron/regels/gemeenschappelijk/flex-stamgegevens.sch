<?xml version="1.0" encoding="UTF-8"?>
<!-- Regels voor flexbestanden uit het document Flexvervoer-export (de genummerde regels FLEX.*). Ze gelden alleen als het bestand flexvervoer bevat ($flex). Variabelen en sleutels staan in _basis.sch, de oplossingen in _oplossingen.sch. -->
<sch:pattern id="FLEX.stamgegevens" xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <sch:rule context="netex:OperationalContext[$flex]">
    <sch:let name="mode" value="normalize-space((netex:VehicleMode)[1])"/>
    <sch:let name="sub" value="normalize-space(netex:TransportSubmode/*[1])"/>
    <sch:assert id="FLEX.ResourceFrame.OperationalContext.A" diagnostics="FLEX.ResourceFrame.OperationalContext.A" role="WARNING" test="$mode = ('unknown', 'all', 'bus', 'metro', 'tram', 'rail', 'water')">OperationalContext <sch:value-of select="@id"/> heeft geen VehicleMode die het NL-profiel kent (unknown, all, bus, metro, tram, rail, water), gevonden: '<sch:value-of select="$mode"/>'</sch:assert>
    <sch:assert id="FLEX.ResourceFrame.OperationalContext.B" diagnostics="FLEX.ResourceFrame.OperationalContext.B" role="WARNING" test="$sub = '' or ($mode = 'bus' and $sub = ('localBus','regionalBus','expressBus','nightBus','mobilityBus','shuttleBus','highFrequencyBus','schoolBus','schoolAndPublicServiceBus','railReplacementBus','demandAndResponseBus','unknown','undefined')) or ($mode = 'metro' and $sub = ('metro','urbanRailway','unknown','undefined')) or ($mode = 'tram' and $sub = ('cityTram','localTram','regionalTram','trainTram','unknown','undefined')) or ($mode = 'rail' and $sub = ('local','highSpeedRail','suburbanRailway','regionalRail','longDistance','international','specialTrain','unknown','undefined')) or ($mode = 'water' and $sub = ('localCarFerry','localPassengerFerry','riverBus','unknown','undefined'))">de TransportSubmode '<sch:value-of select="$sub"/>' van OperationalContext <sch:value-of select="@id"/> past niet bij VehicleMode '<sch:value-of select="$mode"/>'</sch:assert>
  </sch:rule>
  <sch:rule context="netex:PassengerCapacity[$flex][netex:TotalCapacity and netex:SeatingCapacity and netex:StandingCapacity]">
    <sch:assert id="FLEX.ResourceFrame.PassengerCapacity.B" diagnostics="FLEX.ResourceFrame.PassengerCapacity.B" role="WARNING" test="number((netex:TotalCapacity)[1]) = number((netex:SeatingCapacity)[1]) + number((netex:StandingCapacity)[1])">TotalCapacity (<sch:value-of select="netex:TotalCapacity"/>) is niet gelijk aan SeatingCapacity (<sch:value-of select="netex:SeatingCapacity"/>) plus StandingCapacity (<sch:value-of select="netex:StandingCapacity"/>)</sch:assert>
  </sch:rule>
  <sch:rule context="netex:Presentation[$flex] | netex:AlternativePresentation[$flex]">
    <sch:assert id="FLEX.Algemeen.Presentation" diagnostics="FLEX.Algemeen.Presentation" role="WARNING" test="every $c in (netex:Colour, netex:TextColour) satisfies matches(normalize-space($c), '^[0-9A-Fa-f]{6}$')">een kleur in <sch:value-of select="name()"/> is geen RGB-kleur van 6 hexadecimale tekens: <sch:value-of select="string-join((netex:Colour, netex:TextColour), ', ')"/></sch:assert>
  </sch:rule>
  <sch:rule context="netex:ActivationPoint[$flex]">
    <sch:assert id="FLEX.InfrastructureFrame.ActivationPoint.A" diagnostics="FLEX.InfrastructureFrame.ActivationPoint.A" role="WARNING" test="normalize-space((netex:privateCodes/netex:PrivateCode[@type = 'KarAddress'])[1]) != ''">ActivationPoint <sch:value-of select="@id"/> heeft geen PrivateCode van het type KarAddress</sch:assert>
  </sch:rule>
  <sch:rule context="netex:Line[$flex][@responsibilitySetRef = //netex:ResponsibilitySet[netex:roles/netex:ResponsibilityRoleAssignment/netex:ResponsibleAreaRef[starts-with(@ref, 'NL:DOVA:TransportAdministrativeZone:')]]/@id] | netex:FlexibleLine[$flex][@responsibilitySetRef = //netex:ResponsibilitySet[netex:roles/netex:ResponsibilityRoleAssignment/netex:ResponsibleAreaRef[starts-with(@ref, 'NL:DOVA:TransportAdministrativeZone:')]]/@id]">
    <sch:assert id="FLEX.Algemeen.Concessiegebonden-vervoer.A" diagnostics="FLEX.Algemeen.Concessiegebonden-vervoer.A" role="WARNING" test="starts-with((netex:AuthorityRef/@ref)[1], 'NL:DOVA:Authority:')">lijn <sch:value-of select="@id"/> is concessiegebonden, maar heeft geen AuthorityRef naar een Authority uit de DOVA-lijst</sch:assert>
  </sch:rule>
</sch:pattern>
