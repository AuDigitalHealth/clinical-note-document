
Profile: CND_PractitionerRole
Parent: AUCorePractitionerRole
Id: cnd-practitionerrole
Title: "CND PractitionerRole"
Description: "This profile of PractitionerRole defines a Clinical Note Document Practitioner Role."

* ^purpose = "This profile defines the role of a healthcare practitioner in the context of a Clinical Note Document in Australia, ensuring consistent representation of the relationship between practitioners and organisations for clinical note authoring and attribution."
* . ^short = "Clinical Note Document PractitionerRole"

* identifier ^short = "Healthcare provider's identifier"
* practitioner only Reference(CND_Practitioner)
* organization 1..1
* organization only Reference(CND_Organization)
