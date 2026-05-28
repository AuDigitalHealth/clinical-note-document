Profile: AUClinicalNoteDocumentDocumentReference
Parent: DocumentReference
Id: au-clinical-note-document-documentreference
Title: "AU Clinical Note Document - DocumentReference"
Description: "This profile of Document Reference supports Clinical Note Document attachments such as, pathology reports and medication charts. This profile also supports describing a document that is made available to a system and is used for documents that are not authored and assembled in FHIR e.g. documents whose form is an attachment."

* . ^short = "Australian Clinical Note Document DocumentReference"

* subject only Reference(AUClinicalNoteDocumentPatient)
* author only Reference(AUClinicalNoteDocumentOrganization or AUClinicalNoteDocumentPractitionerRole)
* content ^short = "Attachments supporting clinical information such as, pathology reports and medication charts"
* content.attachment ^short = "Attachments might be a PDF or image or other file type"