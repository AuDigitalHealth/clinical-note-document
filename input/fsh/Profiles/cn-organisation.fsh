Alias: $au-hpio = http://hl7.org.au/fhir/StructureDefinition/au-hpio
Alias: $au-abn = http://hl7.org.au/fhir/StructureDefinition/au-australianbusinessnumber
Alias: $au-acn = http://hl7.org.au/fhir/StructureDefinition/au-australiancompanynumber

Profile: CNOrganisation
Parent: AUCoreOrganization
Id: cn-organisation
Title: "CN Organisation"
Description: "This profile defines an organisation."
* ^status = #draft
* ^experimental = false
* obeys cn-org-01
* . ^short = "Australian Organisation Clinical Note Entry"
* . ^definition = "Clinical Note Australian realm Organisation profile often healthcare or related service provision."
* meta ^short = "Metadata on Organisation"
* meta.source 
* identifier[hpio] 1..1
* identifier[abn] 0..1
* identifier contains acn 0..1
* identifier[acn] only $au-acn
* active 1.. 
* active ^short = "Status of Clinical Note Entry Organisation"
* name 1.. 
* name ^short = "Name of Clinical Note Entry Organisation"
* telecom 
* telecom ^short = "Contact Details of Clinical Note Entry Organisation"
* address 1..1

Invariant: cn-org-01
Description: "At least one defined identifier, known to this HC Organisation profile, must be present"
* severity = #error
* expression = "identifier.exists() implies identifier.where(system='http://ns.electronichealth.net.au/id/hi/hpio/1.0' or system='http://ns.electronichealth.net.au/id/pcehr/paio/1.0' or system='http://ns.electronichealth.net.au/id/hi/csp/1.0' or system='http://hl7.org.au/id/abn' or system='http://hl7.org.au/id/acn' or system='http://hl7.org.au/id/arbn' or system='http://hl7.org.au/id/nata-accreditation' or system='http://ns.electronichealth.net.au/id/pharmacy-approval-number').exists()"