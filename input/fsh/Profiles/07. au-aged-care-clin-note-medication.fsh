Profile: AUAgedCareClinNoteMedication
Parent: AUCoreMedication
Id: au-aged-care-clin-note-medication
Title: "AU Aged Care Clinical Note - Medication"
Description: "The purpose of this profile is to provide a core representation of a medication for the electronic exchange of health information between individuals, healthcare providers, and the My Health Record system infrastructure in Australia."

* extension ^slicing.discriminator.type = #value
* extension ^slicing.discriminator.path = "url"
* extension ^slicing.rules = #open
* extension contains
    MedicationBrandName named brandName 0..1 MS
    // $medication-generic-name named genericName 0..1 
// * extension[brandName] MS   
// * extension[genericName] MS
* extension[brandName] ^short = "Medication brand name"
// * extension[genericName] ^short = "Medication generic drug name"
// * ingredient 1..
// * ingredient MS
// * ingredient ^short = "Active ingredient prescribing (AIP)"
// * ingredient.strength MS
// * ingredient.strength ^short = "Medications requested as compound formulas"
// * form MS
