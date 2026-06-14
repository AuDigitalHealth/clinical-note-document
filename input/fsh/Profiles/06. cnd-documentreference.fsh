
Profile: CND_DocumentReference
Parent: DocumentReference
Id: cnd-documentreference
Title: "CND DocumentReference"
Description: "This profile of [Document Reference](https://hl7.org/fhir/R4/documentreference.html) supports Clinical Note Documents attachments such as, pathology reports and medication charts. This profile also supports describing a document that is made available to a system and is used for documents that are not authored and assembled in FHIR e.g. documents whose form is an attachment."
* ^purpose = "This profile defines document reference requirements for attachments in a Clinical Note Document in Australia, ensuring consistent representation of clinical supporting documents such as pathology reports and medication charts that accompany clinical notes exchanged between healthcare providers. "
* . ^short = "Clinical Note Document DocumentReference"

* subject only Reference(CND_Patient)
* author only Reference(CND_Organization or CND_PractitionerRole)
* content ^short = "Attachments supporting clinical information such as, pathology reports and medication charts"
* content.attachment ^short = "Attachments might be a PDF or image or other file type"