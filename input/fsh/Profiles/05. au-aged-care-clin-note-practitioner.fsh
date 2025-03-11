Profile: AUAgedCareClinNotePractitioner
Parent: AUCorePractitioner
Id: au-aged-care-clin-note-practitioner
Title: "AU Aged Care Clinical Note - Practitioner"
Description: "This profile defines a practitioner defines a practitioner, in an Australian Aged Care Clinical Note context."

* ^status = #draft
* ^experimental = false
* ^publisher = "Australian Digital Health Agency"
* ^date = "2025-03-11"
* ^contact.telecom.system = #email
* ^contact.telecom.value = "help@digitalhealth.gov.au"
* ^copyright = "Copyright © 2025 Australian Digital Health Agency - All rights reserved. This content is licensed under a Creative Commons Attribution 4.0 International License. See https://creativecommons.org/licenses/by/4.0/."


* identifier 1..
* identifier ^short = "Healthcare provider's identifier"
* name.family 1..
* name.family ^short = "Healthcare provider's family name"
* name.given 0..
* name.given ^short = "Healthcare provider's given name"
* address 0..
* address ^short = "Healthcare provider's address"
* address ^slicing.discriminator.type = #value
* address ^slicing.discriminator.path = "use"
* address ^slicing.rules = #open
* address contains workplaceAddress 0..*
* address[workplaceAddress].use = #work (exactly)
* telecom 0..
* telecom ^short = "Healthcare provider's electronic communication details"
* telecom ^slicing.discriminator.type = #value
* telecom ^slicing.discriminator.path = "use"
* telecom ^slicing.rules = #open
* telecom contains workplaceCommunicationDetails 0..*
* telecom[workplaceCommunicationDetails].use = #work (exactly)
* qualification 0..
* qualification ^short = "Healthcare provider's profession"
