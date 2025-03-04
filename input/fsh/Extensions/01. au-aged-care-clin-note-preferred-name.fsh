Extension: AUAgedCareClinNotePreferredName
Id: au-aged-care-clin-note-preferred-name
Title: "AU Aged Care Clinical Note Preferred Name"
Description: "This extension applies to Patient, and represents a name by which a patient chooses to be known in the context Facilitates interactions with the individual and can assist in identifying the patient."
Context: Patient
* ^status = #draft
* ^experimental = false
* ^url = "http://ns.electronichealth.net.au/fhir/cn/StructureDefinition/au-aged-care-clin-note-preferred-name"
* ^publisher = "Australian Digital Health Agency"
* ^contact.telecom.system = #email
* ^contact.telecom.value = "help@digitalhealth.gov.au"
* ^copyright = "Copyright © 2025 Australian Digital Health Agency - All rights reserved. This content is licensed under a Creative Commons Attribution 4.0 International License. See https://creativecommons.org/licenses/by/4.0/."
* . ^short = "Name by which a practitioner chooses to be known in the context of the delivery of a specific healthcare service"
* . ^definition = "Name by which a practitioner chooses to be known in the context of the delivery of a specific healthcare service."
* url only uri
* url = "http://ns.electronichealth.net.au/fhir/cn/StructureDefinition/au-aged-care-clin-note-preferred-name" (exactly)
* value[x] 1..
* value[x] only HumanName