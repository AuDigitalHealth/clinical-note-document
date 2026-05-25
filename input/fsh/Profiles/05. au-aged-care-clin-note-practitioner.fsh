Invariant: PracIdentifierLength
Description: "Identifier must be between 1 and 20 characters, allowing the alphabetic and numeric character sets (including special characters), and may contain blank characters."
Expression: "value.length() >= 1 and value.length() <= 20"
Severity: #error

Profile: AUAgedCareClinNotePractitioner
Parent: AUCorePractitioner
Id: au-aged-care-clin-note-practitioner
Title: "AU Aged Care Clinical Note Document - Practitioner"
Description: "This profile defines a practitioner, in an Australian Aged Care Clinical Note Document context."

* . ^short = "Australian Aged Care Clinical Note Document Practitioner"

* identifier 1..*
* identifier obeys PracIdentifierLength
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
