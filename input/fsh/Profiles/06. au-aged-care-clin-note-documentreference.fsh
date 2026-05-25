Profile: AUAgedCareClinNoteDocumentReference
Parent: DocumentReference
Id: au-aged-care-clin-note-documentreference
Title: "AU Aged Care Clinical Note Document - DocumentReference"
Description: "This profile of Document Reference supports Aged Care Clinical Note Documents attachments such as, pathology reports and medication charts. This profile also supports describing a document that is made available to a system and is used for documents that are not authored and assembled in FHIR e.g. documents whose form is an attachment."

* . ^short = "Australian Aged Care Clinical Note Document DocumentReference"

* subject only Reference(AUAgedCareClinNotePatient)
* author only Reference(AUAgedCareClinNoteOrganization or AUAgedCareClinNotePractitionerRole)
* content ^short = "Attachments supporting clinical information such as, pathology reports and medication charts"
* content.attachment ^short = "Attachments might be a PDF or image or other file type"