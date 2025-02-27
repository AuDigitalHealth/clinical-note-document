Alias: $au-medicareprovidernumber = http://hl7.org.au/fhir/StructureDefinition/au-medicareprovidernumber
Alias: $au-nationalprovideridentifieratorganisation = http://hl7.org.au/fhir/StructureDefinition/au-nationalprovideridentifieratorganisation

Profile: CNPractitionerRole
Parent: AUCorePractitionerRole
Id: cn-practitionerrole
Title: "CN Practitioner Role"
Description: "This profile defines a practitioner in role for an organisation at a location providing a healthcare service."
* ^status = #draft
* ^experimental = false
* obeys cn-pracrole-01
* . ^definition = "Directory entry for a provider at a location for an organisation."
* meta ^short = "Metadata on Practitioner Role"
* meta.source 
* identifier 1.. 
* identifier ^slicing.discriminator.type = #pattern
* identifier ^slicing.discriminator.path = "type"
* identifier ^slicing.ordered = false
* identifier ^slicing.rules = #open
* identifier ^short = "Practioner Role Directory Entry Identifiers"
* identifier contains medicareProviderNumber 0..1
* identifier[medicareProviderNumber] only $au-medicareprovidernumber
* identifier contains nationalprovideridentifieratorganisation 0..1
* identifier[nationalprovideridentifieratorganisation] only $au-nationalprovideridentifieratorganisation
* active 1.. 
* active ^short = "Required status"
* practitioner 1.. 
* practitioner only Reference(CNPractitioner)
* practitioner ^short = "Practitioner in the role"
* practitioner ^definition = "Australian practitioner directory entry in this role."
* organization 1.. 
* organization only Reference(CNOrganisation)
* organization ^short = "Organisation providing this role. Reference to be the same Organisation as the referenced HealthcareService for this role."
* organization ^definition = "Australian organisation directory entry providing this role."
* code 
* code ^short = "Directory SNOMED-CT Practitioner Role Code."
* code ^definition = "Healthcare role code for directory lookup."
* specialty 
* specialty ^short = "Directory SNOMED-CT Practitioner Specialty."
* specialty ^definition = "Healthcare specialities for directory lookup."
* location 1..1 
* location only Reference(CNLocation)
* location ^short = "Location at which this role is provided. Reference to be the same Location as the referenced HealthcareService for this role."
* location ^definition = "Location details describing where the role is being provided."
* healthcareService 1..1 
* healthcareService only Reference(HCHealthcareService)
* healthcareService ^short = "Healthcare service at which this role is provided."
* healthcareService ^definition = "Healthcare details describing where the role is being provided."
* telecom 
* telecom ^short = "Contact details for the practitioner in this role."
* telecom ^definition = "Details for contacting the practitioner in this role."
* availableTime.availableStartTime.extension contains $au-timezone named timeZone 0..1
* availableTime.availableEndTime.extension contains $au-timezone named timeZone 0..1
* endpoint 
* endpoint ^short = "Technical endpoints for this practitioner role."
* endpoint ^definition = "Details for service based communication with the practitioner in this role. This can include web services, messaging profiles and other protocol based communication."

Invariant: cn-pracrole-01
Description: "At least one defined identifier, known to this CN Practitioner Role profile, must be present"
* severity = #error
* expression = "identifier.exists() implies identifier.where(type.coding.where(code='VDI' or code='EI') or system='http://ns.electronichealth.net.au/id/medicare-provider-number' or system='http://hl7.org.au/id/npio').exists()"