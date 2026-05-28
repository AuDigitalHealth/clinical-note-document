Profile: AUAgedCareClinNotePractitionerRole
Parent: AUCorePractitionerRole
Id: au-aged-care-clin-note-practitionerrole
Title: "AU Clinical Note Document - PractitionerRole"
Description: "This profile of PractitionerRole defines a Clinical Note Document Practitioner Role."

* . ^short = "Australian Clinical Note Document PractitionerRole"

* identifier ^short = "Healthcare provider's identifier"
* practitioner only Reference(AUAgedCareClinNotePractitioner)
* organization 1..1
* organization only Reference(AUAgedCareClinNoteOrganization)