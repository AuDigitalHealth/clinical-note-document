Profile: ACCND_Bundle
Parent: ClinicalDocumentBundle
Id: accnd-bundle
Title: "ACCND Bundle"
Description: "This profile specialises the [FHIR Clinical Document Bundle](https://build.fhir.org/ig/HL7/fhir-clinical-document/StructureDefinition-clinical-document-bundle.html) for the purposes of the Aged Care Clinical Note Document in Australia."


* . ^short = "Australian Aged Care Clinical Note Document Bundle"

* identifier MS

* timestamp MS

* entry[clinical-document-composition].resource only ACCND_Composition
* entry[clinical-document-composition].resource 1..1

* entry contains
    patient 1..1 MS and
    organization 0..* MS and
    practitionerRole 0..* MS and
    practitioner 0..* MS and
    documentReference 0..* MS and
    medication 0..* MS and
    medicationStatement 0..* MS and
    medicationRequest 0..* MS
    

* entry[patient].resource only ACCND_Patient

* entry[organization].resource only ACCND_Organization or ACCND_Department

* entry[practitionerRole].resource only ACCND_PractitionerRole

* entry[practitioner].resource only ACCND_Practitioner

* entry[documentReference].resource only ACCND_DocumentReference

* entry[medication].resource only ACCND_Medication

* entry[medicationStatement].resource only ACCND_MedicationStatement

* entry[medicationRequest].resource only AUCoreMedicationRequest