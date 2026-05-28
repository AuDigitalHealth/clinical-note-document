Profile: ACCND_PractitionerRole
Parent: AUCorePractitionerRole
Id: accnd-practitionerrole
Title: "ACCND PractitionerRole"
Description: "This profile of PractitionerRole defines a Aged Care Clinical Note Document Practitioner Role."

* . ^short = "Australian Aged Care Clinical Note Document PractitionerRole"

* identifier ^short = "Healthcare provider's identifier"
* practitioner only Reference(ACCND_Practitioner)
* organization 1..1
* organization only Reference(ACCND_Organization)