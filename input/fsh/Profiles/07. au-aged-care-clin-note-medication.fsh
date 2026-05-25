Profile: AUAgedCareClinNoteMedication
Parent: AUCoreMedication
Id: au-aged-care-clin-note-medication
Title: "AU Aged Care Clinical Note Document - Medication"
Description: "The purpose of this profile is to provide a representation of a medication for the electronic exchange of health information between individuals, healthcare providers, and the My Health Record system infrastructure in Australia."

* . ^short = "Australian Aged Care Clinical Note Document Medication"

* extension ^slicing.discriminator.type = #value
* extension ^slicing.discriminator.path = "url"
* extension ^slicing.rules = #open
* extension ^slicing.description = "Extensions on Medications"
* extension ^slicing.ordered = false

* extension contains
    MedicationBrandName named brandName 0..1 MS and
    MedicationGenericName named genericName 0..1 MS

* ingredient 1..* MS
* ingredient ^short = "Active ingredient prescribing (AIP)"
* ingredient.strength MS
* ingredient.strength ^short = "Medications requested as compound formulas"
* form MS
