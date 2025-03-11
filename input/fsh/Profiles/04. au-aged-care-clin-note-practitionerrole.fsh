Profile: AUAgedCareClinNotePractitionerRole
Parent: AUCorePractitionerRole
Id: au-aged-care-clin-note-practitionerrole
Title: "AU Aged Care Clinical Note - PractitionerRole"
Description: "This profile of PractitionerRole defines a Aged Care Health Note Practitioner Role."

* ^status = #draft
* ^experimental = false
* ^publisher = "Australian Digital Health Agency"
* ^date = "2025-03-11"
* ^contact.telecom.system = #email
* ^contact.telecom.value = "help@digitalhealth.gov.au"
* ^copyright = "Copyright © 2025 Australian Digital Health Agency - All rights reserved. This content is licensed under a Creative Commons Attribution 4.0 International License. See https://creativecommons.org/licenses/by/4.0/."

* identifier 1..
* identifier ^short = "Healthcare provider's identifier"
* practitioner only Reference(AUAgedCareClinNotePractitioner)
* organization 1..1
* organization only Reference(AUAgedCareClinNoteOrganization)