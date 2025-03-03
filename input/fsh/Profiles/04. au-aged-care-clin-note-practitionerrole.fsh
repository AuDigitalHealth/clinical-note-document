Profile: AUAgedCareClinNotePractitionerRole
Parent: AUCorePractitionerRole
Id: au-aged-care-clin-note-practitionerrole
Title: "AU Aged Care Clinical Note - PractitionerRole"
Description: "TBD"

* ^status = #draft
* ^experimental = false

* practitioner only Reference(AUAgedCareClinNotePractitioner)

* organization 1..1
* organization only Reference(AUAgedCareClinNoteOrganization)