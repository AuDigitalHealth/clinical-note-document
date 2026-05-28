Profile: CND_PractitionerRole
Parent: AUCorePractitionerRole
Id: cnd-practitionerrole
Title: "CND PractitionerRole"
Description: "This profile of PractitionerRole defines a Aged Care Clinical Note Document Practitioner Role."

* . ^short = "Australian Aged Care Clinical Note Document PractitionerRole"

* identifier ^short = "Healthcare provider's identifier"
* practitioner only Reference(CND_Practitioner)
* organization 1..1
* organization only Reference(CND_Organization)