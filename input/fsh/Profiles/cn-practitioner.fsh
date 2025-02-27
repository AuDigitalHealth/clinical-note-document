Alias: $au-hpii = http://hl7.org.au/fhir/StructureDefinition/au-hpii

Profile: CNPractitioner
Parent: AUCorePractitioner
Id: cn-practitioner
Title: "CN Practitioner"
Description: "This profile defines Clinical Note details of an individual person delivering health related services."
* ^status = #draft
* ^experimental = false
* . ^short = "Australian Practitioner Clinical Note Entry"
* . ^definition = "Clinical Note entry for a person who is directly or indirectly involved in the provisioning of healthcare."
* identifier[hpii] 1..1
* identifier[hpii] ^short = "HPI-I for Clinical Note Entry Practitioner"
* identifier[hpii] ^definition = "National identifier for the individual provider"
* active 1.. 
* active ^short = "Required status"
* name ^slicing.discriminator.type = #value
* name ^slicing.discriminator.path = "use"
* name ^slicing.rules = #openAtEnd
* name ^sliceName = "clinicalnote-practitioner-name"
* name[clinicalnote-practitioner-name] ^short = "Practitioner name"
* name[clinicalnote-practitioner-name] ^definition = "Name used by practitioner that may be searched for in this clinicalnote entry"
* name[clinicalnote-practitioner-name].family 1..
* name[clinicalnote-practitioner-name].given 1..