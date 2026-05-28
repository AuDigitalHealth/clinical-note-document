Profile: AUClinicalNoteDocumentPractitionerRole
Parent: AUCorePractitionerRole
Id: au-clinical-note-document-practitionerrole
Title: "AU Clinical Note Document - PractitionerRole"
Description: "This profile of PractitionerRole defines a Clinical Note Document Practitioner Role."

* . ^short = "Australian Clinical Note Document PractitionerRole"

* identifier ^short = "Healthcare provider's identifier"
* practitioner only Reference(AUClinicalNoteDocumentPractitioner)
* organization 1..1
* organization only Reference(AUClinicalNoteDocumentOrganization)