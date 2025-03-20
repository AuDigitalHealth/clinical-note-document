Profile: AUAgedCareClinNoteBundle
Parent: ClinicalDocumentBundle
Id: au-aged-care-clin-note-bundle
Title: "AU Aged Care Clinical Note - Bundle"
Description: "This profile specialises the [FHIR Clinical Document Bundle](https://build.fhir.org/ig/HL7/fhir-clinical-document/StructureDefinition-clinical-document-bundle.html) for the purposes of the Aged Care Clinical Note in Australia."


* . ^short = "Australian Aged Care Clinical Note document Bundle"

* entry[clinical-document-composition].resource only AUAgedCareClinNoteComposition
* entry[clinical-document-composition].resource 1..1

* entry contains
    patient 1..1 MS and
    organization 0..* MS and
    department 0..* MS and
    practitionerRole 0..* MS and
    practitioner 0..* MS and
    documentReference 0..* MS and
    medication 0..* MS and
    medicationStatement 0..* MS and
    medicationRequest 0..* MS
    

* entry[patient].resource only AUAgedCareClinNotePatient
* entry[patient].resource 1..1

* entry[organization].resource only AUAgedCareClinNoteOrganization

* entry[department].resource only AUAgedCareClinNoteDepartment

* entry[practitionerRole].resource only AUAgedCareClinNotePractitionerRole

* entry[practitioner].resource only AUAgedCareClinNotePractitioner

* entry[documentReference].resource only AUAgedCareClinNoteDocumentReference

* entry[medication].resource only AUAgedCareClinNoteMedication

* entry[medicationStatement].resource only AUAgedCareClinNoteMedicationStatement

* entry[medicationRequest].resource only AUCoreMedicationRequest