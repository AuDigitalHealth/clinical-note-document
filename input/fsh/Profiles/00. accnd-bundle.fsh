Profile: CND_Bundle
Parent: ClinicalDocumentBundle
Id: cnd-bundle
Title: "CND Bundle"
Description: "This profile specialises the [FHIR Clinical Document Bundle](https://build.fhir.org/ig/HL7/fhir-clinical-document/StructureDefinition-clinical-document-bundle.html) for the purposes of the Aged Care Clinical Note Document in Australia."


* . ^short = "Australian Aged Care Clinical Note Document Bundle"

* identifier MS

* timestamp MS

* entry[clinical-document-composition].resource only CND_Composition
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
    

* entry[patient].resource only CND_Patient

* entry[organization].resource only CND_Organization or CND_Department

* entry[practitionerRole].resource only CND_PractitionerRole

* entry[practitioner].resource only CND_Practitioner

* entry[documentReference].resource only CND_DocumentReference

* entry[medication].resource only CND_Medication

* entry[medicationStatement].resource only CND_MedicationStatement

* entry[medicationRequest].resource only AUCoreMedicationRequest