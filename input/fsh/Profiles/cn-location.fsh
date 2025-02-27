// Alias: $au-physical-states-territories = http://hl7.org.au/fhir/ValueSet/au-physical-states-territories

Profile: CNLocation
Parent: AUCoreLocation
Id: cn-location
Title: "CN Location"
Description: "This profile defines a provider directory entry for a location."
* ^status = #draft
* ^experimental = false
* obeys cn-loc-01
* . ^short = "Australian Location Entry"
* meta ^short = "Metadata on Location"
* meta.source 
* identifier 1.. 
* status 1.. 
* status ^short = "Required status"
* address 1.. 
* address ^short = "Australian location"

Invariant: cn-loc-01
Description: "At least one defined identifier, known to this CN Location profile, should be present"
* severity = #warning
* expression = "identifier.exists() implies identifier.where(system='http://ns.electronichealth.net.au/id/location-specific-practice-number' or system='http://hl7.org.au/id/nata-site').exists()"