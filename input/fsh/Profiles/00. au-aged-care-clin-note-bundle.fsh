Profile: AUClinicalNoteDocumentBundle
Parent: ClinicalDocumentBundle
Id: au-aclinical-note-document-bundle
Title: "AU Clinical Note Document - Bundle"
Description: "This profile specialises the [FHIR Clinical Document Bundle](https://build.fhir.org/ig/HL7/fhir-clinical-document/StructureDefinition-clinical-document-bundle.html) for the purposes of the Clinical Note Document in Australia."


* . ^short = "Australian Clinical Note Document Bundle"

* identifier MS

* timestamp MS

* entry[clinical-document-composition].resource only AUClinicalNoteDocumentComposition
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
    

* entry[patient].resource only AUClinicalNoteDocumentPatient

* entry[organization].resource only AUClinicalNoteDocumentOrganization or AUClinicalNoteDocumentDepartment

* entry[practitionerRole].resource only AUClinicalNoteDocumentPractitionerRole

* entry[practitioner].resource only AUClinicalNoteDocumentPractitioner

* entry[documentReference].resource only AUClinicalNoteDocumentDocumentReference

* entry[medication].resource only AUClinicalNoteDocumentMedication

* entry[medicationStatement].resource only AUClinicalNoteDocumentMedicationStatement

* entry[medicationRequest].resource only AUClinicalNoteDocumentMedicationRequest