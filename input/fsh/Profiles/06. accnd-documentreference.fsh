Profile: ACCND_DocumentReference
Parent: DocumentReference
Id: accnd-documentreference
Title: "ACCND DocumentReference"
Description: "This profile of Document Reference supports Aged Care Clinical Note Documents attachments such as, pathology reports and medication charts. This profile also supports describing a document that is made available to a system and is used for documents that are not authored and assembled in FHIR e.g. documents whose form is an attachment."

* . ^short = "Australian Aged Care Clinical Note Document DocumentReference"

* subject only Reference(ACCND_Patient)
* author only Reference(ACCND_Organization or ACCND_PractitionerRole)
* content ^short = "Attachments supporting clinical information such as, pathology reports and medication charts"
* content.attachment ^short = "Attachments might be a PDF or image or other file type"