Invariant: inv-01-practitioner-identifier-length
Description: "Identifier must be between 1 and 20 characters, allowing the alphabetic and numeric character sets (including special characters), and may contain blank characters."
Expression: "value.length() >= 1 and value.length() <= 20"
Severity: #error

Profile: CND_Practitioner
Parent: AUCorePractitioner
Id: cnd-practitioner
Title: "CND Practitioner"
Description: "This profile constrains [AU Core Practitioner](https://hl7.org.au/fhir/core/StructureDefinition-au-core-practitioner.html) to meet the requirements of this Implementation Guide for a practitioner. Implementers are highly encouraged to review AU Core Practitioner profile before using this profile. This profile defines a practitioner, in a Clinical Note Document context. "

* ^purpose = "This profile defines practitioner identification and demographic requirements for a Clinical Note Document in Australia, ensuring consistent capture of healthcare provider details including professional identifiers, qualifications, and contact information for clinical note authoring attribution."
* . ^short = "Clinical Note Document Practitioner"

* identifier 1..*
* identifier obeys inv-01-practitioner-identifier-length
* identifier ^short = "Healthcare provider's identifier"
* name.family ^short = "Healthcare provider's family name"
* name.given ^short = "Healthcare provider's given name"
* address ^short = "Healthcare provider's address"
* address ^slicing.discriminator.type = #value
* address ^slicing.discriminator.path = "use"
* address ^slicing.rules = #open
* address contains workplaceAddress 0..*
* address[workplaceAddress].use = #work (exactly)
* telecom ^short = "Healthcare provider's electronic communication details"
* telecom ^slicing.discriminator.type = #value
* telecom ^slicing.discriminator.path = "use"
* telecom ^slicing.rules = #open
* telecom contains workplaceCommunicationDetails 0..*
* telecom[workplaceCommunicationDetails].use = #work (exactly)
* qualification ^short = "Healthcare provider's profession"
