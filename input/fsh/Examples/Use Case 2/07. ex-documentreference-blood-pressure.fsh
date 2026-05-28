Instance: ex-documentreference-blood-pressure
InstanceOf: AUAgedCareClinNoteDocumentReference
Usage: #example
Title: "Example DocumentReference - Blood Pressure Management"
Description: "An example of a document reference that conforms to [AU Aged Care Clinical Note Document Document - DocumentReference](StructureDefinition-au-aged-care-clin-note-documentreference.html) profile. This example represents managing blood pressure guide by the Heart Foundation."

* status = #current
* type = $loinc#77411-7 "Cardiology Education note"


* content.attachment.contentType = #application/pdf
* content.attachment.url = "https://assets.contentstack.io/v3/assets/blt8a393bb3b76c0ede/bltb991e38e5f923469/659c8651b177906d3ad0425c/Blood-pressure-brochure.pdf"
* content.attachment.title = "High blood pressure - Understanding and managing your blood pressure"