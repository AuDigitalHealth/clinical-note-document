
Alias: $au-hpio = http://hl7.org.au/fhir/StructureDefinition/au-hpio
Alias: $au-timezone = http://hl7.org.au/fhir/StructureDefinition/au-timezone
Alias: $cn-healthcare-service-type = http://ns.electronichealth.net.au/fhir/hc/ValueSet/hc-healthcare-service-type

Profile: HCHealthcareService
Parent: AUBaseHealthcareService
Id: hc-healthcareservice
Title: "HC Healthcare Service"
Description: "This profile defines a provider HealthConnect entry for a healthcare service or category of services delivered at a location by an organisation."
* ^status = #draft
* ^experimental = false
* obeys inv-cn-01
* . ^definition = "AgedCareClinicalNote entry for a healthcare service at a location by an organisation."
* meta ^short = "Metadata on Healthcare Service"
* meta.source 
* identifier 1..
* identifier ^slicing.discriminator.type = #pattern
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.ordered = false
* identifier ^slicing.rules = #open
* identifier ^definition = "Identifier for the HealthCare Service that is used to identify the HealthCare Service across multiple disparate systems."
* identifier contains hpio 1..1
* identifier[hpio] only $au-hpio
* active 1.. 
* active ^short = "Required status"
* providedBy 1.. 
* providedBy only Reference(CNOrganisation)
* providedBy ^short = "Providing organisation"
* type 1..* 
* type ^short = "A high-level descriptor denoting the type of organisation"
* type from $cn-healthcare-service-type (required)
* specialty 1..1 
* specialty ^short = "A low-level descriptor denoting the unit of services that the organisation offers"
* location 1..1 
* location only Reference(CNLocation)
* location ^short = "Single location for this service"
* name 1.. 
* name ^short = "Healthcare service name"
* comment ^short = "Additional details of the services that the organisation offers"
* telecom 
* telecom ^short = "Contact details"
* availableTime 1..
* availableTime.availableStartTime 
* availableTime.availableStartTime.extension[timeZone] ^sliceName = "timeZone"
* availableTime.availableStartTime.extension[timeZone] ^short = "The date on which an organisation commences offering a service"
* availableTime.availableEndTime 
* availableTime.availableEndTime.extension[timeZone] ^sliceName = "timeZone"
* availableTime.availableEndTime.extension[timeZone] ^short = "The date on which an organisation ceases to offer a service"
* notAvailable
* notAvailable.description
* notAvailable.during
* notAvailable.during ^short = "Date range that the service is not available - can be open-ended if service is closing"
* notAvailable.during ^definition = "Date range that the service is not available - can be open-ended if service is closing."
* endpoint 
* endpoint ^short = "Technical endpoints for this healthcare service."

Invariant: inv-cn-01
Description: "At least one defined identifier, known to this HC Healthcare Service profile, must be present"
* severity = #error
* expression = "identifier.exists() implies identifier.where(type.coding.code='VDI' or system='http://ns.electronichealth.net.au/id/hi/hpio/1.0' or system='http://ns.electronichealth.net.au/id/residential-aged-care-service-id').exists()"

