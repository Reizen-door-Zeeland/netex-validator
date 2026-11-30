<?xml version="1.0" encoding="UTF-8"?>
<!-- GEGENEREERD door schematron/tools/xsd2sch.py uit de NL XSD's 9.3.0, 9.4.0, 9.4.1-draft: niet met de hand wijzigen.
     sleutels: xsl:key-declaraties voor de regels in uniek.sch en verwijzingen.sch.
     Bereik: alle versies (9.3.0, 9.4.0, 9.4.1-draft). Geen zelfstandig schema: gebruik schematron/nl-<versie>.sch. -->
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" queryBinding="xslt2">
  <xsl:key name="Codespace_UniqueId" match="netex:Codespace" use="string-join((string(@id)), '|')"/>
  <xsl:key name="Codespace_AnyVersionedKey" match="netex:Codespace" use="string-join((string(@id)), '|')"/>
  <xsl:key name="Codespace_AnyVersionedKey_Xmlns" match="netex:Codespace/netex:Xmlns" use="string-join((string(.)), '|')"/>
  <xsl:key name="DataSource_UniqueBy_Id_Version" match="netex:DataSource" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DataSource_AnyVersionedKey" match="netex:DataSource" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DataSource_AnyKey" match="netex:DataSource" use="string-join((string(@id)), '|')"/>
  <xsl:key name="Branding_UniqueBy_Id_Version" match="netex:Branding" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Branding_AnyVersionedKey" match="netex:Branding" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ResponsibilityRole_UniqueBy_Id_Version" match="netex:ResponsibilityRole" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ResponsibilityRole_AnyVersionedKey" match="netex:ResponsibilityRole" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ResponsibilitySet_UniqueBy_Id_Version" match="netex:ResponsibilitySet | netex:DelegatedResponsibilitySet" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ResponsibilitySet_AnyVersionedKey" match="netex:ResponsibilitySet" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfResponsibilityRole_UniqueBy_Id_Version" match="netex:TypeOfResponsibilityRole" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfResponsibilityRole_AnyVersionedKey" match="netex:TypeOfResponsibilityRole" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ResponsibilityRoleAssignment_UniqueBy_Id_Version" match="netex:ResponsibilityRoleAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ResponsibilityRoleAssignment_AnyVersionedKey" match="netex:ResponsibilityRoleAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Entity_Entity_UniqueBy_Id_Version" match="netex:Entity_Entity" use="string-join((string(@id)), '|')"/>
  <xsl:key name="Entity_Entity_AnyVersionedKey" match="netex:Entity_Entity" use="string-join((string(@id)), '|')"/>
  <xsl:key name="TypeOfEntity_UniqueBy_Id_Version" match="netex:TypeOfEntity" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfEntity_AnyVersionedKey" match="netex:TypeOfEntity" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Version_UniqueBy_Id_Version" match="netex:Version" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Version_AnyVersionedKey" match="netex:Version" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfFrame_UniqueBy_Id_Version" match="netex:TypeOfFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfFrame_AnyVersionedKey" match="netex:TypeOfFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="AlternativeText_UniqueBy_Id_AttributeName_UseForLanguage_Version" match="netex:AlternativeText" use="string-join((string(@id), string(@attributeName), string(@useForLanguage), string(@version)), '|')"/>
  <xsl:key name="AlternativeName_UniqueBy_Id_Version_useForLanguage" match="netex:AlternativeName" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfValidity_UniqueBy_Id_Version" match="netex:TypeOfValidity" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfValidity_AnyVersionedKey" match="netex:TypeOfValidity" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ValueSet_UniqueBy_Id_Version" match="netex:ValueSet" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ValueSet_AnyVersionedKey" match="netex:ValueSet" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PricingParameterSet_UniqueBy_Id_Version" match="netex:PricingParameterSet" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PricingParameterSet_AnyVersionedKey" match="netex:PricingParameterSet" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ResourceFrame_UniqueBy_Id_Version" match="netex:ResourceFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ResourceFrame_AnyVersionedKey" match="netex:ResourceFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CompositeFrame_UniqueBy_Id_Version" match="netex:CompositeFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CompositeFrame_AnyVersionedKey" match="netex:CompositeFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GeneralFrame_UniqueBy_Id_Version" match="netex:GeneralFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GeneralFrame_AnyVersionedKey" match="netex:GeneralFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServiceCalendarFrame_UniqueBy_Id_Version" match="netex:ServiceCalendarFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServiceCalendarFrame_AnyVersionedKey" match="netex:ServiceCalendarFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="InfrastructureFrame_UniqueBy_Id_Version" match="netex:InfrastructureFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="InfrastructureFrame_AnyVersionedKey" match="netex:InfrastructureFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="SiteFrame_UniqueBy_Id_Version" match="netex:SiteFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="SiteFrame_AnyVersionedKey" match="netex:SiteFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServiceFrame_UniqueBy_Id_Version" match="netex:ServiceFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServiceFrame_AnyVersionedKey" match="netex:ServiceFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TimetableFrame_UniqueBy_Id_Version" match="netex:TimetableFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TimetableFrame_AnyVersionedKey" match="netex:TimetableFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="VehicleScheduleFrame_UniqueBy_Id_Version" match="netex:VehicleScheduleFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="VehicleScheduleFrame_AnyVersionedKey" match="netex:VehicleScheduleFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DriverScheduleFrame_UniqueBy_Id_Version" match="netex:DriverScheduleFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DriverScheduleFrame_AnyVersionedKey" match="netex:DriverScheduleFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="FareFrame_UniqueBy_Id_Version" match="netex:FareFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="FareFrame_AnyVersionedKey" match="netex:FareFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="SalesTransactionFrame_UniqueBy_Id_Version" match="netex:SalesTransactionFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="SalesTransactionFrame_AnyVersionedKey" match="netex:SalesTransactionFrame" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GeneralGroupOfEntities_UniqueBy_Id_Version" match="netex:GeneralGroupOfEntities" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GeneralGroupOfEntities_AnyVersionedKey" match="netex:GeneralGroupOfEntities" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PurposeOfGrouping_UniqueBy_Id_Version" match="netex:PurposeOfGrouping" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PurposeOfGrouping_AnyVersionedKey" match="netex:PurposeOfGrouping" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Point_AnyVersionedKey" match="netex:Point | netex:RoutePoint | netex:TimingPoint | netex:ReliefPoint | netex:ParkingPoint | netex:GaragePoint | netex:ScheduledStopPoint | netex:RoadJunction | netex:RailwayJunction | netex:WireJunction | netex:ActivationPoint | netex:BeaconPoint | netex:TrafficControlPoint | netex:PathJunction | netex:FareScheduledStopPoint | netex:BorderPoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfPoint_UniqueBy_Id_Version" match="netex:TypeOfPoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfPoint_AnyVersionedKey" match="netex:TypeOfPoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Link_AnyVersionedKey" match="netex:Link | netex:RouteLink | netex:TimingLink | netex:PathLink | netex:ServiceLink | netex:RoadElement | netex:RailwayElement | netex:WireElement | netex:ActivationLink" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfLink_AnyVersionedKey" match="netex:TypeOfLink" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfZone_AnyVersionedKey" match="netex:TypeOfZone" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointOnLink_UniqueBy_Id_Version" match="netex:PointOnLink | netex:StartPointOnLink | netex:EndPointOnLink" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointOnLink_AnyVersionedKey" match="netex:PointOnLink" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CommonSection_UniqueBy_Id_Version" match="netex:CommonSection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CommonSection_AnyVersionedKey" match="netex:CommonSection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GeneralSection_UniqueBy_Id_Version" match="netex:GeneralSection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GeneralSection_AnyVersionedKey" match="netex:GeneralSection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ParentSection_AnyVersionedKey" match="netex:CommonSection | netex:GeneralSection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointOnSection_UniqueBy_Id_Version" match="netex:PointOnSection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointOnSection_AnyVersionedKey" match="netex:PointOnSection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LinkOnSection_UniqueBy_Id_Version" match="netex:LinkOnSection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LinkOnSection_AnyVersionedKey" match="netex:LinkOnSection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="SectionInSequence_UniqueBy_Id_Version" match="netex:SectionInSequence" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Zone_AnyVersionedKey" match="netex:Zone | netex:TariffZone | netex:FareZone | netex:RoutingConstraintZone | netex:ConnectionZone | netex:PointOfInterest | netex:Parking | netex:ParkingArea | netex:ParkingBay | netex:TopographicPlace | netex:Quay | netex:AccessSpace | netex:PointOfInterestSpace | netex:StopPlace | netex:Garage | netex:EquipmentPlace | netex:FlexibleArea | netex:HailAndRideArea | netex:FlexibleQuay | netex:StopPlaceEntance | netex:Entrance | netex:PointOfInterestEntrance | netex:BoardingPosition | netex:VehicleStoppingPlace | netex:VehicleEntrance | netex:TransportAdministrativeZone" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TariffZone_UniqueBy_Id_Version" match="netex:TariffZone" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TariffZone_AnyVersionedKey" match="netex:TariffZone | netex:FareZone" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfProjection_UniqueBy_Id_Version" match="netex:TypeOfProjection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfProjection_AnyVersionedKey" match="netex:TypeOfProjection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LinkSequence_AnyVersionedKey" match="netex:Route | netex:JourneyPattern | netex:TimingPattern | netex:ServicePattern | netex:ServiceJourneyPattern | netex:DeadRunServicePattern | netex:NavigationPath" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointProjection_UniqueBy_Id_Version" match="netex:PointProjection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointProjection_AnyVersionedKey" match="netex:PointProjection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LinkProjection_UniqueBy_Id_Version" match="netex:LinkProjection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LinkProjection_AnyVersionedKey" match="netex:LinkProjection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ZoneProjection_UniqueBy_Id_Version" match="netex:ZoneProjection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ZoneProjection_AnyVersionedKey" match="netex:ZoneProjection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LinkSequenceProjection_UniqueBy_Id_Version" match="netex:LinkSequenceProjection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LinkSequenceProjection_AnyVersionedKey" match="netex:LinkSequenceProjection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfLinkSequence_UniqueBy_Id_Version" match="netex:TypeOfLinkSequence" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfLinkSequence_AnyVersionedKey" match="netex:TypeOfLinkSequence" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GroupOfLinkSequences_UniqueBy_Id_Version" match="netex:GroupOfLinkSequences" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GroupOfLinkSequences_AnyVersionedKey" match="netex:GroupOfLinkSequences" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="SimpleFeature_UniqueBy_Id_Version" match="netex:SimpleFeature" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="SimpleFeature_AnyVersionedKey" match="netex:SimpleFeature" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ComplexFeature_UniqueBy_Id_Version" match="netex:ComplexFeature" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ComplexFeature_AnyVersionedKey" match="netex:ComplexFeature" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfFeature_UniqueBy_Id_Version" match="netex:TypeOfFeature" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfFeature_AnyVersionedKey" match="netex:TypeOfFeature" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Place_AnyVersionedKey" match="netex:Place | netex:TopographicPlace | netex:RoadAddress | netex:PostalAddress | netex:Garage | netex:StopPlace | netex:Quay | netex:BoardingPosition | netex:AccessSpace | netex:StopPlaceEntrance | netex:FlexibleStopPlace | netex:FlexibleArea | netex:HailAndRideArea | netex:PointOfInterest | netex:PointOfInterestSpace | netex:PointOfInterestEntrance | netex:PathJunction | netex:SiteEntrance | netex:Parking | netex:ParkingBay | netex:ParkingArea | netex:VehicleStoppingPlace" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfOrganisation_UniqueBy_Id_Version" match="netex:TypeOfOrganisation" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfOrganisation_AnyVersionedKey" match="netex:TypeOfOrganisation" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Organisation_AnyVersionedKey" match="netex:GeneralOrganisation | netex:Authority | netex:Operator | netex:ServicedOrganisation | netex:TravelAgent | netex:ManagementAgent | netex:RetailConsortium" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="OrganisationPart_UniqueBy_Id_Version" match="netex:OrganisationPart" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="OrganisationPart_AnyVersionedKey" match="netex:OrganisationPart" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Department_UniqueBy_Id_Version" match="netex:Department" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Department_AnyVersionedKey" match="netex:Department | netex:OperatingDepartment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Address_AnyVersionedKey" match="netex:RoadAddress | netex:PostalAddress" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PostalAddress_UniqueBy_Id_Version" match="netex:PostalAddress" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PostalAddress_AnyVersionedKey" match="netex:PostalAddress" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RoadAddress_UniqueBy_Id_Version" match="netex:RoadAddress" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RoadAddress_AnyVersionedKey" match="netex:RoadAddress" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Operator_UniqueBy_Id_Version" match="netex:Operator" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Operator_AnyVersionedKey" match="netex:Operator" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Authority_UniqueBy_Id_Version" match="netex:Authority" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Authority_AnyVersionedKey" match="netex:Authority" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GroupOfOperators_UniqueBy_Id_Version" match="netex:GroupOfOperators" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GroupOfOperators_AnyVersionedKey" match="netex:GroupOfOperators" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="OperatingDepartment_UniqueBy_Id_Version" match="netex:OperatingDepartment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="OperatingDepartment_AnyVersionedKey" match="netex:OperatingDepartment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="OperationalContext_UniqueBy_Id_Version" match="netex:OperationalContext" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="OperationalContext_AnyVersionedKey" match="netex:OperationalContext" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ControlCentre_UniqueBy_Id_Version" match="netex:ControlCentre" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ControlCentre_AnyVersionedKey" match="netex:ControlCentre" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TransportAdministrativeZone_UniqueBy_Id_Version" match="netex:TransportAdministrativeZone" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TransportAdministrativeZone_AnyVersionedKey" match="netex:TransportAdministrativeZone" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GeneralOrganisation_UniqueBy_Id_Version" match="netex:GeneralOrganisation" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GeneralOrganisation_AnyVersionedKey" match="netex:GeneralOrganisation" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServicedOrganisation_UniqueBy_Id_Version" match="netex:ServicedOrganisation" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServicedOrganisation_AnyVersionedKey" match="netex:ServicedOrganisation" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ManagementAgent_AnyVersionedKey" match="netex:ManagementAgent" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TravelAgent_AnyVersionedKey" match="netex:TravelAgent" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Blacklist_UniqueBy_Id_Version" match="netex:Blacklist" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Blacklist_AnyVersionedKey" match="netex:Blacklist" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Whitelist_UniqueBy_Id_Version" match="netex:Whitelist" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Whitelist_AnyVersionedKey" match="netex:Whitelist" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Equipment_UniqueBy_Id_Version" match="netex:Equipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Equipment_AnyVersionedKey" match="netex:Equipment | netex:PlaceEquipment | netex:InstalledEquipment | netex:ActualVehicleEquipment | netex:TicketValidatorEquipment | netex:TicketingEquipment | netex:SanitaryEquipment | netex:PassengerSafetyEquipment | netex:RubbishDisposalEquipment | netex:PassengerInformationEquipment | netex:EntranceEquipment | netex:LiftEquipment | netex:EscalatorEquipment | netex:TravelatorEquipment | netex:StaircaseEquipment | netex:RampEquipment | netex:RoughSurface | netex:PlaceLighting | netex:PlaceSign | netex:PlaceSign | netex:HeadingSign | netex:GeneralSign | netex:WaitingRoomEquipment | netex:ShelterEquipment | netex:SeatingEquipment | netex:TrolleyStandEquipment | netex:LuggageLockerEquipment | netex:CycleParkingEquipment | netex:AccessVehicleEquipment | netex:WheelchairVehicleEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfEquipment_UniqueBy_Id_Version" match="netex:TypeOfEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfEquipment_AnyVersionedKey" match="netex:TypeOfEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PurposeOfEquipmentProfile_UniqueBy_Id_Version" match="netex:PurposeOfEquipmentProfile" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PurposeOfEquipmentProfile_AnyVersionedKey" match="netex:PurposeOfEquipmentProfile" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="EquipmentPlace_UniqueBy_Id_Version" match="netex:EquipmentPlace" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="EquipmentPlace_AnyVersionedKey" match="netex:EquipmentPlace" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="EquipmentPosition_UniqueBy_Id_Version" match="netex:EquipmentPosition" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="EquipmentPosition_AnyVersionedKey" match="netex:EquipmentPosition" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="AccessEquipment_AnyVersionedKey" match="netex:EntranceEquipment | netex:LiftEquipment | netex:RampEquipment | netex:StaircaseEquipment | netex:EscalatorEquipment | netex:TravelatorEquipment | netex:RoughSurface | netex:PlaceLighting" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="EntranceEquipment_UniqueBy_Id_Version" match="netex:EntranceEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="EntranceEquipment_AnyVersionedKey" match="netex:EntranceEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LiftEquipment_UniqueBy_Id_Version" match="netex:LiftEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LiftEquipment_AnyVersionedKey" match="netex:LiftEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="StaircaseEquipment_UniqueBy_Id_Version" match="netex:StaircaseEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="StaircaseEquipment_AnyVersionedKey" match="netex:StaircaseEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="EscalatorEquipment_UniqueBy_Id_Version" match="netex:EscalatorEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="EscalatorEquipment_AnyVersionedKey" match="netex:EscalatorEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TravelatorEquipment_UniqueBy_Id_Version" match="netex:TravelatorEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TravelatorEquipment_AnyVersionedKey" match="netex:TravelatorEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RampEquipment_UniqueBy_Id_Version" match="netex:RampEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RampEquipment_AnyVersionedKey" match="netex:RampEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="QueuingEquipment_UniqueBy_Id_Version" match="netex:QueuingEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="QueuingEquipment_AnyVersionedKey" match="netex:QueuingEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CrossingEquipment_UniqueBy_Id_Version" match="netex:CrossingEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CrossingEquipment_AnyVersionedKey" match="netex:CrossingEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PlaceLighting_UniqueBy_Id_Version" match="netex:PlaceLighting" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PlaceLighting_AnyVersionedKey" match="netex:PlaceLighting" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RoughSurface_UniqueBy_Id_Version" match="netex:RoughSurface" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RoughSurface_AnyVersionedKey" match="netex:RoughSurface" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="WaitingRoomEquipment_UniqueBy_Id_Version" match="netex:WaitingRoomEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="WaitingRoomEquipment_AnyVersionedKey" match="netex:WaitingRoomEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ShelterEquipment_UniqueBy_Id_Version" match="netex:ShelterEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ShelterEquipment_AnyVersionedKey" match="netex:ShelterEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="SeatingEquipment_UniqueBy_Id_Version" match="netex:SeatingEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="SeatingEquipment_AnyVersionedKey" match="netex:SeatingEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PlaceSign_UniqueBy_Id_Version" match="netex:PlaceSign" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PlaceSign_AnyVersionedKey" match="netex:PlaceSign" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="HeadingSign_UniqueBy_Id_Version" match="netex:HeadingSign" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="HeadingSign_AnyVersionedKey" match="netex:HeadingSign" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GeneralSign_UniqueBy_Id_Version" match="netex:GeneralSign" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GeneralSign_AnyVersionedKey" match="netex:GeneralSign" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PassengerEquipment_AnyVersionedKey" match="netex:TicketingEquipment | netex:TicketValidatorEquipment | netex:SanitaryEquipment | netex:RubbishDisposalEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TicketValidatorEquipment_UniqueBy_Id_Version" match="netex:TicketValidatorEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TicketValidatorEquipment_AnyVersionedKey" match="netex:TicketValidatorEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TicketingEquipment_UniqueBy_Id_Version" match="netex:TicketingEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TicketingEquipment_AnyVersionedKey" match="netex:TicketingEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PassengerSafetyEquipment_UniqueBy_Id_Version" match="netex:PassengerSafetyEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PassengerSafetyEquipment_AnyVersionedKey" match="netex:PassengerSafetyEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RubbishDisposalEquipment_UniqueBy_Id_Version" match="netex:RubbishDisposalEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RubbishDisposalEquipment_AnyVersionedKey" match="netex:RubbishDisposalEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="SanitaryEquipment_UniqueBy_Id_Version" match="netex:SanitaryEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="SanitaryEquipment_AnyVersionedKey" match="netex:SanitaryEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TrolleyStandEquipment_UniqueBy_Id_Version" match="netex:TrolleyStandEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TrolleyStandEquipment_AnyVersionedKey" match="netex:TrolleyStandEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="WheelchairVehicleEquipment_UniqueBy_Id_Version" match="netex:WheelchairVehicleEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="WheelchairVehicleEquipment_AnyVersionedKey" match="netex:WheelchairVehicleEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="AccessVehicleEquipment_UniqueBy_Id_Version" match="netex:AccessVehicleEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="AccessVehicleEquipment_AnyVersionedKey" match="netex:AccessVehicleEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CycleParkingEquipment_UniqueBy_Id_Version" match="netex:CycleParkingEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CycleParkingEquipment_AnyVersionedKey" match="netex:CycleParkingEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LocalService_UniqueBy_Id_Version" match="netex:LocalService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LocalService_AnyVersionedKey" match="netex:LocalService | netex:TicketingService | netex:AssistanceService | netex:AssistanceBookingService | netex:LuggageService | netex:LeftLuggageService | netex:CustomerService | netex:ComplaintsService | netex:LostPropertyService | netex:MeetingPointService | netex:HireService | netex:MoneyService | netex:RetailService | netex:CateringService | netex:CommunicationService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TicketingService_UniqueBy_Id_Version" match="netex:TicketingService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TicketingService_AnyVersionedKey" match="netex:TicketingService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="AssistanceService_UniqueBy_Id_Version" match="netex:AssistanceService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="AssistanceService_AnyVersionedKey" match="netex:AssistanceService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="AssistanceBookingService_UniqueBy_Id_Version" match="netex:AssistanceBookingService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="AssistanceBookingService_AnyVersionedKey" match="netex:AssistanceBookingService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LuggageService_UniqueBy_Id_Version" match="netex:LuggageService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LuggageService_AnyVersionedKey" match="netex:LuggageService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ComplaintsService_UniqueBy_Id_Version" match="netex:ComplaintsService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ComplaintsService_AnyVersionedKey" match="netex:ComplaintsService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CustomerService_UniqueBy_Id_Version" match="netex:CustomerService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CustomerService_AnyVersionedKey" match="netex:CustomerService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LostPropertyService_UniqueBy_Id_Version" match="netex:LostPropertyService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LostPropertyService_AnyVersionedKey" match="netex:LostPropertyService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="MeetingPointService_UniqueBy_Id_Version" match="netex:MeetingPointService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="MeetingPointService_AnyVersionedKey" match="netex:MeetingPointService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="HireService_UniqueBy_Id_Version" match="netex:HireService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="HireService_AnyVersionedKey" match="netex:HireService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="MoneyService_UniqueBy_Id_Version" match="netex:MoneyService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="MoneyService_AnyVersionedKey" match="netex:MoneyService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RetailService_UniqueBy_Id_Version" match="netex:RetailService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RetailService_AnyVersionedKey" match="netex:RetailService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CateringService_UniqueBy_Id_Version" match="netex:CateringService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CateringService_AnyVersionedKey" match="netex:CateringService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CommunicationService_UniqueBy_Id_Version" match="netex:CommunicationService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CommunicationService_AnyVersionedKey" match="netex:CommunicationService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="AccessibilityAssessment_AnyVersionedKey" match="netex:AccessibilityAssessment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DayType_UniqueBy_Id_Version" match="netex:DayType | netex:FareDayType" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DayType_AnyVersionedKey" match="netex:DayType | netex:OrganisationDayType | netex:FareDayType" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="FareDayType_AnyVersionedKey" match="netex:FareDayType" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Timeband_UniqueBy_Id_Version" match="netex:Timeband" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Timeband_AnyVersionedKey" match="netex:Timeband" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GroupOfTimebands_UniqueBy_Id_Version" match="netex:GroupOfTimebands" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GroupOfTimebands_AnyVersionedKey" match="netex:GroupOfTimebands" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServiceCalendar_UniqueBy_Id_Version" match="netex:ServiceCalendar" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServiceCalendar_AnyVersionedKey" match="netex:ServiceCalendar" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="OperatingDay_UniqueCalendarDateInCalendar" match="netex:ServiceCalendarFrame/netex:operatingDays/netex:OperatingDay" use="string-join((string(CalendarDate), string(@version)), '|')"/>
  <xsl:key name="OperatingDay_AnyVersionedKey" match="netex:OperatingDay" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="OperatingPeriod_UniqueBy_Id_Version" match="netex:OperatingPeriod" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="OperatingPeriod_AnyVersionedKey" match="netex:OperatingPeriod" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DayTypeAssignment_UniqueBy_Id_Version" match="netex:DayTypeAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DayTypeAssignment_AnyVersionedKey" match="netex:DayTypeAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ValidityCondition_UniqueBy_Id_Version" match="netex:ValidityCondition | netex:ValidityTrigger | netex:ValidityRuleParameter" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ValidityCondition_AnyVersionedKey" match="netex:ValidityCondition | netex:ValidityTrigger | netex:ValidityRuleParameter | netex:AvailabilityCondition" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="AvailabilityCondition_AnyVersionedKey" match="netex:AvailabilityCondition | netex:SimpleAvailabilityCondition | netex:ValidDuring" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Vehicle_UniqueBy_Id_Version" match="netex:Vehicle" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Vehicle_UniqueRegistrationNumber" match="netex:Vehicle" use="string-join((string(RegistrationNumber), string(@version)), '|')"/>
  <xsl:key name="Vehicle_AnyVersionedKey" match="netex:Vehicle" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="VehicleType_UniqueBy_Id_Version" match="netex:VehicleType" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="VehicleType_AnyVersionedKey" match="netex:VehicleType" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="VehicleModel_UniqueBy_Id_Version" match="netex:VehicleModel" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="VehicleModel_AnyVersionedKey" match="netex:VehicleModel" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="VehicleEquipmentProfile_UniqueBy_Id_Version" match="netex:VehicleEquipmentProfile" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="VehicleEquipmentProfile_AnyVersionedKey" match="netex:VehicleEquipmentProfile" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Train_UniqueBy_Id_Version" match="netex:Train" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Train_AnyVersionedKey" match="netex:Train" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CompoundTrain_UniqueBy_Id_Version" match="netex:CompoundTrain" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CompoundTrain_AnyVersionedKey" match="netex:CompoundTrain" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TrainElement_UniqueBy_Id_Version" match="netex:TrainElement" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TrainElement_AnyVersionedKey" match="netex:TrainElement" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TrainComponent_UniqueBy_Id_Version" match="netex:TrainComponent" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TrainComponent_AnyVersionedKey" match="netex:TrainComponent" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TrainInCompoundTrain_UniqueBy_Id_Version" match="netex:TrainInCompoundTrain" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TrainInCompoundTrain_AnyVersionedKey" match="netex:TrainInCompoundTrain" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TopographicPlace_UniqueBy_Id_Version" match="netex:TopographicPlace" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TopographicPlace_AnyVersionedKey" match="netex:TopographicPlace" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Access_UniqueBy_Id_Version" match="netex:Access" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Access_AnyVersionedKey" match="netex:Access" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfPlace_UniqueBy_Id_Version" match="netex:TypeOfPlace" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfPlace_AnyVersionedKey" match="netex:TypeOfPlace" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfTransfer_UniqueBy_Id_Version" match="netex:TypeOfTransfer" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfTransfer_AnyVersionedKey" match="netex:TypeOfTransfer" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Site_AnyVersionedKey" match="netex:StopPlace | netex:Parking | netex:PointOfInterest | netex:ServiceSite" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Entrance_AnyVersionedKey" match="netex:Entrance | netex:StopPlaceEntrance | netex:PointOfInterestEntrance" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Level_UniqueBy_Id_Version" match="netex:Level" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Level_AnyVersionedKey" match="netex:Level" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServiceSite_UniqueBy_Id_Version" match="netex:ServiceSite" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServiceSite_AnyVersionedKey" match="netex:ServiceSite" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GroupOfStopPlaces_UniqueBy_Id_Version" match="netex:GroupOfStopPlaces" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GroupOfStopPlaces_AnyVersionedKey" match="netex:GroupOfStopPlaces" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="StopPlace_UniqueBy_Id_Version" match="netex:StopPlace" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="StopPlace_AnyVersionedKey" match="netex:StopPlace" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="StopPlaceEntrance_UniqueBy_Id_Version" match="netex:StopPlaceEntrance" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="StopPlaceEntrance_AnyVersionedKey" match="netex:StopPlaceEntrance" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="AccessSpace_UniqueBy_Id_Version" match="netex:AccessSpace" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="AccessSpace_AnyVersionedKey" match="netex:AccessSpace" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Quay_UniqueBy_Id_Version" match="netex:Quay" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Quay_AnyVersionedKey" match="netex:Quay" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="BoardingPosition_UniqueBy_Id_Version" match="netex:BoardingPosition" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="BoardingPosition_AnyVersionedKey" match="netex:BoardingPosition" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="VehicleStoppingPlace_UniqueBy_Id_Version" match="netex:VehicleStoppingPlace" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="VehicleStoppingPlace_AnyVersionedKey" match="netex:VehicleStoppingPlace" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="FlexibleStopPlace_UniqueBy_Id_Version" match="netex:FlexibleStopPlace" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="FlexibleStopPlace_AnyVersionedKey" match="netex:FlexibleStopPlace" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="FlexibleArea_UniqueBy_Id_Version" match="netex:FlexibleArea" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="FlexibleArea_AnyVersionedKey" match="netex:FlexibleArea" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointOfInterest_UniqueBy_Id_Version" match="netex:PointOfInterest" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointOfInterest_AnyVersionedKey" match="netex:PointOfInterest" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointOfInterestSpace_UniqueBy_Id_Version" match="netex:PointOfInterestSpace" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointOfInterestSpace_AnyVersionedKey" match="netex:PointOfInterestSpace" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointOfInterestEntrance_UniqueBy_Id_Version" match="netex:PointOfInterestEntrance" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointOfInterestEntrance_AnyVersionedKey" match="netex:PointOfInterestEntrance" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointOfInterestClassification_UniqueBy_Id_Version" match="netex:PointOfInterestClassification" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointOfInterestClassification_AnyVersionedKey" match="netex:PointOfInterestClassification" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointOfInterestClassificationHierarchy_UniqueBy_Id_Version" match="netex:PointOfInterestClassificationHierarchy" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointOfInterestClassificationHierarchy_AnyVersionedKey" match="netex:PointOfInterestClassificationHierarchy" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Parking_UniqueBy_Id_Version" match="netex:Parking" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Parking_AnyVersionedKey" match="netex:Parking" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ParkingCapacity_UniqueBy_Id_Version" match="netex:ParkingCapacity" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ParkingCapacity_AnyVersionedKey" match="netex:ParkingCapacity" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ParkingArea_UniqueBy_Id_Version" match="netex:ParkingArea" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ParkingArea_AnyVersionedKey" match="netex:ParkingArea" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ParkingBay_UniqueBy_Id_Version" match="netex:ParkingBay" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ParkingBay_AnyVersionedKey" match="netex:ParkingBay" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ParkingPassengerEntrance_UniqueBy_Id_Version" match="netex:ParkingPassengerEntrance" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ParkingPassengerEntrance_AnyVersionedKey" match="netex:ParkingPassengerEntrance" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ParkingEntranceForVehicles_UniqueBy_Id_Version" match="netex:ParkingEntranceForVehicles" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ParkingEntranceForVehicles_AnyVersionedKey" match="netex:ParkingEntranceForVehicles" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ParkingTariff_UniqueBy_Id_Version" match="netex:ParkingTariff" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ParkingTariff_AnyVersionedKey" match="netex:ParkingTariff" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CheckConstraint_UniqueBy_Id_Version" match="netex:CheckConstraint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CheckConstraint_AnyVersionedKey" match="netex:CheckConstraint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CheckConstraintDelay_UniqueBy_Id_Version" match="netex:CheckConstraintDelay" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CheckConstraintDelay_AnyVersionedKey" match="netex:CheckConstraintDelay" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CheckConstraintThroughput_UniqueBy_Id_Version" match="netex:CheckConstraintThroughput" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CheckConstraintThroughput_AnyVersionedKey" match="netex:CheckConstraintThroughput" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PathLink_UniqueBy_Id_Version" match="netex:PathLink" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PathLink_AnyVersionedKey" match="netex:PathLink | netex:SitePathLink" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PathJunction_UniqueBy_Id_Version" match="netex:PathJunction | netex:PathLink/netex:FromPointRef" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PathJunction_AnyVersionedKey" match="netex:PathJunction" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="NavigationPath_UniqueBy_Id_Version" match="netex:NavigationPath" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="NavigationPath_AnyVersionedKey" match="netex:NavigationPath" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="NavigationPathAssignment_UniqueBy_Id_Version" match="netex:NavigationPathAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="NavigationPathAssignment_AnyVersionedKey" match="netex:NavigationPathAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PathLinkInSequence_UniqueBy_Id_Version" match="netex:PathLinkInSequence" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PathLinkInSequence_AnyVersionedKey" match="netex:PathLinkInSequence" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PlaceInSequence_UniqueBy_Id_Version" match="netex:PlaceInSequence" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PlaceInSequence_AnyVersionedKey" match="netex:PlaceInSequence" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="AccessSummary_UniqueBy_Id_Version" match="netex:AccessSummary" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="AccessSummary_AnyVersionedKey" match="netex:AccessSummary" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RoadJunction_UniqueBy_Id_Version" match="netex:RoadJunction" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RoadJunction_AnyVersionedKey" match="netex:RoadJunction" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RoadElement_UniqueBy_Id_Version" match="netex:RoadElement" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RoadElement_AnyVersionedKey" match="netex:RoadElement" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RailwayJunction_UniqueBy_Id_Version" match="netex:RailwayJunction" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RailwayJunction_AnyVersionedKey" match="netex:RailwayJunction" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RailwayElement_UniqueBy_Id_Version" match="netex:RailwayElement" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RailwayElement_AnyVersionedKey" match="netex:RailwayElement" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="WireJunction_UniqueBy_Id_Version" match="netex:WireJunction" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="WireJunction_AnyVersionedKey" match="netex:WireJunction" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="WireElement_UniqueBy_Id_Version" match="netex:WireElement" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="WireElement_AnyVersionedKey" match="netex:WireElement" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="InfrastructurePoint_AnyVersionedKey" match="netex:RoadJunction | netex:RailwayJunction | netex:WireJunction" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="InfrastructureLink_AnyVersionedKey" match="netex:RoadElement | netex:RailwayElement | netex:Element" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="VehicleTypeAtPoint_UniqueBy_Id_Version" match="netex:VehicleTypeAtPoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="VehicleTypeAtPoint_AnyVersionedKey" match="netex:VehicleTypeAtPoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RestrictedManoeuvre_UniqueBy_Id_Version" match="netex:RestrictedManoeuvre" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RestrictedManoeuvre_AnyVersionedKey" match="netex:RestrictedManoeuvre" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="OvertakingPossibility_UniqueBy_Id_Version" match="netex:OvertakingPossibility" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="OvertakingPossibility_AnyVersionedKey" match="netex:OvertakingPossibility" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="MeetingRestriction_UniqueBy_Id_Version" match="netex:MeetingRestriction" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="MeetingRestriction_AnyVersionedKey" match="netex:MeetingRestriction" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ActivationPoint_UniqueBy_Id_Version" match="netex:ActivationPoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ActivationPoint_AnyVersionedKey" match="netex:ActivationPoint | netex:BeaconPoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ActivationLink_UniqueBy_Id_Version" match="netex:ActivationLink" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ActivationLink_AnyVersionedKey" match="netex:ActivationLink" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="BeaconPoint_UniqueBy_Id_Version" match="netex:BeaconPoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="BeaconPoint_AnyVersionedKey" match="netex:BeaconPoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TrafficControlPoint_UniqueBy_Id_Version" match="netex:TrafficControlPoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TrafficControlPoint_AnyVersionedKey" match="netex:TrafficControlPoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ActivationAssignment_UniqueBy_Id_Version" match="netex:ActivationAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ActivationAssignment_AnyVersionedKey" match="netex:ActivationAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfActivation_UniqueBy_Id_Version" match="netex:TypeOfActivation" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfActivation_AnyVersionedKey" match="netex:TypeOfActivation" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Network_UniqueBy_Id_Version" match="netex:Network" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Network_AnyVersionedKey" match="netex:Network" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Line_UniqueBy_Id_Version" match="netex:Line" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Line_AnyVersionedKey" match="netex:Line | netex:FlexibleLine" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GroupOfLines_UniqueBy_Id_Version" match="netex:GroupOfLines" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GroupOfLines_AnyVersionedKey" match="netex:GroupOfLines | netex:Network" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="AllowedLineDirection_UniqueBy_Id_Version" match="netex:AllowedLineDirection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="AllowedLineDirection_AnyVersionedKey" match="netex:AllowedLineDirection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Direction_UniqueBy_Id_Version" match="netex:Direction" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Direction_AnyVersionedKey" match="netex:Direction" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Route_UniqueBy_Id_Version" match="netex:Route" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Route_AnyVersionedKey" match="netex:Route" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RoutePoint_UniqueBy_Id_Version" match="netex:RoutePoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RoutePoint_AnyVersionedKey" match="netex:RoutePoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RouteLink_UniqueBy_Id_Version" match="netex:RouteLink" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RouteLink_AnyVersionedKey" match="netex:RouteLink" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointOnRoute_UniqueBy_Id_Version" match="netex:PointOnRoute" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointOnRoute_AnyVersionedKey" match="netex:PointOnRoute" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CrewBase_UniqueBy_Id_Version" match="netex:CrewBase" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CrewBase_AnyVersionedKey" match="netex:CrewBase" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Garage_UniqueBy_Id_Version" match="netex:Garage" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Garage_AnyVersionedKey" match="netex:Garage" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ReliefPoint_UniqueBy_Id_Version" match="netex:ReliefPoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ReliefPoint_AnyVersionedKey" match="netex:ReliefPoint | netex:GaragePoint | netex:ParkingPoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GaragePoint_UniqueBy_Id_Version" match="netex:GaragePoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GaragePoint_AnyVersionedKey" match="netex:GaragePoint | netex:ParkingPoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ParkingPoint_UniqueBy_Id_Version" match="netex:ParkingPoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ParkingPoint_AnyVersionedKey" match="netex:ParkingPoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DestinationDisplay_UniqueBy_Id_Version" match="netex:DestinationDisplay" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DestinationDisplay_AnyVersionedKey" match="netex:DestinationDisplay" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Notice_UniqueBy_Id_Version" match="netex:Notice" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Notice_AnyVersionedKey" match="netex:Notice" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="NoticeAssignment_UniqueBy_Id_Version" match="netex:NoticeAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="NoticeAssignment_AnyVersionedKey" match="netex:NoticeAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="SalesNoticeAssignment_UniqueBy_Id_Version" match="netex:SalesNoticeAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="SalesNoticeAssignment_AnyVersionedKey" match="netex:SalesNoticeAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LineNetwork_UniqueBy_Id_Version" match="netex:LineNetwork" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LineNetwork_AnyVersionedKey" match="netex:LineNetwork" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LineSection_UniqueBy_Id_Version" match="netex:LineSection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LineSection_AnyVersionedKey" match="netex:LineSection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TimingPoint_UniqueBy_Id_Version" match="netex:TimingPoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TimingPoint_AnyVersionedKey" match="netex:TimingPoint | netex:ScheduledStopPoint | netex:ReliefPoint | netex:GaragePoint | netex:ParkingPoint | netex:FareScheduledStopPoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TimingLink_UniqueBy_Id_Version" match="netex:TimingLink" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TimingLink_AnyVersionedKey" match="netex:TimingLink | netex:ServiceLink" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TimingPattern_UniqueBy_Id_Version" match="netex:TimingPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TimingPattern_AnyVersionedKey" match="netex:TimingPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointInTimingPattern_UniqueBy_Id_Version" match="netex:PointInTimingPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointInTimingPatternChild_AnyVersionedKey" match="netex:PointInTimingPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ScheduledStopPoint_UniqueBy_Id_Version" match="netex:ScheduledStopPoint | netex:FareScheduledStopPoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ScheduledStopPoint_AnyVersionedKey" match="netex:ScheduledStopPoint | netex:FareScheduledStopPoint" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServiceLink_UniqueBy_Id_Version" match="netex:ServiceLink" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServiceLink_AnyVersionedKey" match="netex:ServiceLink" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="StopArea_UniqueBy_Id_Version" match="netex:StopArea" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="StopArea_AnyVersionedKey" match="netex:StopArea" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DefaultConnection_UniqueBy_Id_Version" match="netex:DefaultConnection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DefaultConnection_AnyVersionedKey" match="netex:DefaultConnection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Connection_UniqueBy_Id_Version" match="netex:Connection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Connection_AnyVersionedKey" match="netex:Connection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="SiteConnection_UniqueBy_Id_Version" match="netex:SiteConnection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="SiteConnection_AnyVersionedKey" match="netex:SiteConnection" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RoutingConstraintZone_UniqueBy_Id_Version" match="netex:RoutingConstraintZone" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RoutingConstraintZone_AnyVersionedKey" match="netex:RoutingConstraintZone" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServiceExclusion_UniqueBy_Id_Version" match="netex:ServiceExclusion" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServiceExclusion_AnyVersionedKey" match="netex:ServiceExclusion" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="InterchangeRule_UniqueBy_Id_Version" match="netex:InterchangeRule" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="InterchangeRule_AnyVersionedKey" match="netex:InterchangeRule" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TransferRestriction_UniqueBy_Id_Version" match="netex:TransferRestriction" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TransferRestriction_AnyVersionedKey" match="netex:TransferRestriction" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PassengerStopAssignment_UniqueBy_Id_Version" match="netex:PassengerStopAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PassengerStopAssignment_AnyVersionedKey" match="netex:PassengerStopAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TrainStopAssignment_UniqueBy_Id_Version" match="netex:TrainStopAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TrainStopAssignment_AnyVersionedKey" match="netex:TrainStopAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TrainComponentLabelAssignment_UniqueBy_Id_Version" match="netex:TrainComponentLabelAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TrainComponentLabelAssignment_AnyVersionedKey" match="netex:TrainComponentLabelAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DynamicStopAssignment_UniqueBy_Id_Version" match="netex:DynamicStopAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DynamicStopAssignment_AnyVersionedKey" match="netex:DynamicStopAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="VehicleTypeStopAssignment_UniqueBy_Id_Version" match="netex:VehicleTypeStopAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="VehicleTypeStopAssignment_AnyVersionedKey" match="netex:VehicleTypeStopAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyPattern_UniqueBy_Id_Version" match="netex:JourneyPattern | netex:ServiceJourneyPattern | netex:DeadRunJourneyPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyPattern_AnyVersionedKey" match="netex:JourneyPattern | netex:ServiceJourneyPattern | netex:DeadRunJourneyPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointInJourneyPattern_UniqueBy_Id_Version" match="netex:PointInJourneyPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PointInJourneyPattern_AnyVersionedKey" match="netex:PointInJourneyPattern | netex:TimingPointInJourneyPattern | netex:StopPointInJourneyPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TimingPointInJourneyPattern_UniqueBy_Id_Version" match="netex:TimingPointInJourneyPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TimingPointInJourneyPattern_AnyVersionedKey" match="netex:TimingPointInJourneyPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="StopPointInJourneyPattern_UniqueBy_Id_Version" match="netex:StopPointInJourneyPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="StopPointInJourneyPattern_AnyVersionedKey" match="netex:StopPointInJourneyPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LinkInJourneyPattern_UniqueBy_Id_Version" match="netex:LinkInJourneyPattern | netex:ServiceLinkInJourneyPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LinkInJourneyPattern_AnyVersionedKey" match="netex:LinkInJourneyPattern | netex:TimingLinkInJourneyPattern | netex:ServiceLinkInJourneyPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServiceLinkInJourneyPattern_UniqueBy_Id_Version" match="netex:ServiceLinkInJourneyPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServiceLinkInJourneyPattern_AnyVersionedKey" match="netex:ServiceLinkInJourneyPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TimingLinkInJourneyPattern_UniqueBy_Id_Version" match="netex:TimingLinkInJourneyPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TimingLinkInJourneyPattern_AnyVersionedKey" match="netex:TimingLinkInJourneyPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfJourneyPattern_UniqueBy_Id_Version" match="netex:TypeOfJourneyPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfJourneyPattern_AnyVersionedKey" match="netex:TypeOfJourneyPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyPatternRunTime_UniqueBy_Id_Version" match="netex:JourneyPatternRunTime" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyPatternRunTime_AnyVersionedKey" match="netex:JourneyPatternRunTime" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyPatternWaitTime_UniqueBy_Id_Version" match="netex:JourneyPatternWaitTime" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyPatternWaitTime_AnyVersionedKey" match="netex:JourneyPatternWaitTime" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyPatternLayover_UniqueBy_Id_Version" match="netex:JourneyPatternLayover" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyPatternLayover_AnyVersionedKey" match="netex:JourneyPatternLayover" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServicePattern_UniqueBy_Id_Version" match="netex:ServicePattern | netex:DeadRunPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServicePattern_AnyVersionedKey" match="netex:ServicePattern | netex:DeadRunPattern" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TimeDemandType_UniqueBy_Id_Version" match="netex:TimeDemandType" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TimeDemandType_AnyVersionedKey" match="netex:TimeDemandType" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TimeDemandTypeAssignment_UniqueBy_Id_Version" match="netex:TimeDemandTypeAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TimeDemandTypeAssignment_AnyVersionedKey" match="netex:TimeDemandTypeAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TimeDemandProfile_UniqueBy_Id_Version" match="netex:TimeDemandProfile" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TimeDemandProfile_AnyVersionedKey" match="netex:TimeDemandProfile" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyRunTime_UniqueBy_Id_Version" match="netex:JourneyRunTime" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyRunTime_AnyVersionedKey" match="netex:JourneyRunTime" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PassengerInformationEquipment_UniqueBy_Id_Version" match="netex:PassengerInformationEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="PassengerInformationEquipment_AnyVersionedKey" match="netex:PassengerInformationEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfPassengerInformationEquipment_UniqueBy_Id_Version" match="netex:TypeOfPassengerInformationEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfPassengerInformationEquipment_AnyVersionedKey" match="netex:TypeOfPassengerInformationEquipment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LogicalDisplay_UniqueBy_Id_Version" match="netex:LogicalDisplay" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="LogicalDisplay_AnyVersionedKey" match="netex:LogicalDisplay" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DisplayAssignment_UniqueBy_Id_Version" match="netex:DisplayAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DisplayAssignment_AnyVersionedKey" match="netex:DisplayAssignment" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Journey_UniqueBy_Id_Version" match="netex:Journey" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="VehicleJourney_UniqueBy_Id_Version" match="netex:VehicleJourney" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServiceJourney_UniqueBy_Id_Version" match="netex:ServiceJourney" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TemplateVehicleourney_UniqueBy_Id_Version" match="netex:TemplateVehicleJourney" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DeadRun_UniqueBy_Id_Version" match="netex:DeadRun" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Journey_AnyVersionedKey" match="netex:ServiceJourney | netex:VehicleJourney | netex:DeadRun | netex:SpecialService | netex:TemplateServiceJourney | netex:DatedServiceJourney" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfService_UniqueBy_Id_Version" match="netex:TypeOfService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfService_AnyVersionedKey" match="netex:TypeOfService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfProductCategory_UniqueBy_Id_Version" match="netex:TypeOfProductCategory" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TypeOfProductCategory_AnyVersionedKey" match="netex:TypeOfProductCategory" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TrainNumber_UniqueBy_Id_Version" match="netex:TrainNumber" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TrainNumber_AnyVersionedKey" match="netex:TrainNumber" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Call_UniqueBy_Id_Version" match="netex:Call" use="string-join((string(././@id), string(././@version)), '|')"/>
  <xsl:key name="Call_AnyVersionedKey" match="netex:Call" use="string-join((string(././@id), string(././@version)), '|')"/>
  <xsl:key name="GroupOfServices_UniqueBy_Id_Version" match="netex:GroupOfServices" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GroupOfServices_AnyVersionedKey" match="netex:GroupOfServices" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GroupOfServicesMember_UniqueBy_Id_Version" match="netex:GroupOfServicesMember" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="GroupOfServicesMember_AnyVersionedKey" match="netex:GroupOfServicesMember" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyFrequencyGroup_UniqueBy_Id_Version" match="netex:JourneyFrequencyGroup" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyFrequencyGroup_AnyVersionedKey" match="netex:HeadwayJourneyGroup" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="HeadwayJourneyGroup_UniqueBy_Id_Version" match="netex:HeadwayJourneyGroup" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="HeadwayJourneyGroup_AnyVersionedKey" match="netex:HeadwayJourneyGroup" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RhythmicalJourneyGroup_UniqueBy_Id_Version" match="netex:RhythmicalJourneyGroup" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="RhythmicalJourneyGroup_AnyVersionedKey" match="netex:RhythmicalJourneyGroup" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyPart_UniqueBy_Id_Version" match="netex:JourneyPart" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyPart_AnyVersionedKey" match="netex:JourneyPart" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyPartPosition_UniqueBy_Id_Version" match="netex:JourneyPartPosition" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyPartPosition_AnyVersionedKey" match="netex:JourneyPartPosition" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CoupledJourney_UniqueBy_Id_Version" match="netex:CoupledJourney" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CoupledJourney_AnyVersionedKey" match="netex:CoupledJourney" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyPartCouple_UniqueBy_Id_Version" match="netex:JourneyPartCouple" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyPartCouple_AnyVersionedKey" match="netex:JourneyPartCouple" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyMeeting_UniqueBy_Id_Version" match="netex:JourneyMeeting" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyMeeting_AnyVersionedKey" match="netex:JourneyMeeting" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyAccounting_UniqueBy_Id_Version" match="netex:JourneyAccounting" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="JourneyAccounting_AnyVersionedKey" match="netex:JourneyAccounting" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DefaultInterchange_UniqueBy_Id_Version" match="netex:DefaultInterchange" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DefaultInterchange_AnyVersionedKey" match="netex:DefaultInterchange" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServiceJourneyInterchange_UniqueBy_Id_Version" match="netex:ServiceJourneyInterchange" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServiceJourneyInterchange_AnyVersionedKey" match="netex:ServiceJourneyInterchange" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServiceJourneyPatternInterchange_UniqueBy_Id_Version" match="netex:ServiceJourneyPatternInterchange" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServiceJourneyPatternInterchange_AnyVersionedKey" match="netex:ServiceJourneyPatternInterchange" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="SpecialService_UniqueBy_Id_Version" match="netex:SpecialService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="SpecialService_AnyVersionedKey" match="netex:SpecialService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DatedSpecialService_UniqueBy_Id_Version" match="netex:DatedSpecialService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DatedSpecialService_AnyVersionedKey" match="netex:DatedSpecialService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServiceFacilitySet_UniqueBy_Id_Version" match="netex:ServiceFacilitySet" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ServiceFacilitySet_AnyVersionedKey" match="netex:ServiceFacilitySet" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Accommodation_UniqueBy_Id_Version" match="netex:Accommodation" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Accommodation_AnyVersionedKey" match="netex:Accommodation" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="OnboardStay_UniqueBy_Id_Version" match="netex:OnboardStay" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="OnboardStay_AnyVersionedKey" match="netex:OnboardStay" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="SiteFacilitySet_UniqueBy_Id_Version" match="netex:SiteFacilitySet" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="SiteFacilitySet_AnyVersionedKey" match="netex:SiteFacilitySet" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Block_UniqueBy_Id_Version" match="netex:Block" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="Block_AnyVersionedKey" match="netex:Block | netex:TrainBlock | netex:CompoundBlock" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CompoundBlock_UniqueBy_Id_Version" match="netex:CompoundBlock" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CompoundBlock_AnyVersionedKey" match="netex:CompoundBlock" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TrainBlock_UniqueBy_Id_Version" match="netex:TrainBlock" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TrainBlock_AnyVersionedKey" match="netex:TrainBlock | netex:CompoundBlock" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="BlockPart_UniqueBy_Id_Version" match="netex:BlockPart" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="BlockPart_AnyVersionedKey" match="netex:BlockPart | netex:TrainBlockPart" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TrainBlockPart_UniqueBy_Id_Version" match="netex:TrainBlockPart" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="TrainBlockPart_AnyVersionedKey" match="netex:TrainBlockPart" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CourseOfJourneys_UniqueBy_Id_Version" match="netex:CourseOfJourneys" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="CourseOfJourneys_AnyVersionedKey" match="netex:CourseOfJourneys" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ReliefOpportunity_UniqueBy_Id_Version" match="netex:ReliefOpportunity" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="ReliefOpportunity_AnyVersionedKey" match="netex:ReliefOpportunity" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="VehicleService_UniqueBy_Id_Version" match="netex:VehicleService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="VehicleService_AnyVersionedKey" match="netex:VehicleService" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="VehicleServicePart_UniqueBy_Id_Version" match="netex:VehicleServicePart" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="VehicleServicePart_AnyVersionedKey" match="netex:VehicleServicePart" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DutyPart_UniqueBy_Id_Version" match="netex:DutyPart" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DutyPart_AnyVersionedKey" match="netex:DutyPart" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="AccountableElementPart_UniqueBy_Id_Version" match="netex:AccountableElementPart" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="AccountableElementPart_AnyVersionedKey" match="netex:AccountableElementPart" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="AccountableElement_UniqueBy_Id_Version" match="netex:AccountableElement" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="AccountableElement_AnyVersionedKey" match="netex:AccountableElement" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DriverTrip_UniqueBy_Id_Version" match="netex:DriverTrip" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DriverTrip_AnyVersionedKey" match="netex:DriverTrip" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DriverTripTime_UniqueBy_Id_Version" match="netex:DriverTripTime" use="string-join((string(@id), string(@version)), '|')"/>
  <xsl:key name="DriverTripTime_AnyVersionedKey" match="netex:DriverTripTime" use="string-join((string(@id), string(@version)), '|')"/>
</sch:schema>
