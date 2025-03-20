Profile: AUAgedCareClinNotePractitionerRole
Parent: AUCorePractitionerRole
Id: au-aged-care-clin-note-practitionerrole
Title: "AU Aged Care Clinical Note - PractitionerRole"
Description: "This profile of PractitionerRole defines a Aged Care Health Note Practitioner Role."

* . ^short = "Australian Aged Care Clinical Note PractitionerRole"

* identifier ^short = "Healthcare provider's identifier"
* practitioner only Reference(AUAgedCareClinNotePractitioner)
* organization 1..1
* organization only Reference(AUAgedCareClinNoteOrganization)