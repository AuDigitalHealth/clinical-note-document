
Profile: CND_Medication
Parent: AUCoreMedication
Id: cnd-medication
Title: "CND Medication"
Description: "This profile constrains [AU Core Medication](https://hl7.org.au/fhir/core/StructureDefinition-au-core-medication.html)to meet the requirements of this Implementation Guide for medications. Implementers are highly encouraged to review AU Core Medication profile before using this profile. The purpose of this profile is to provide a representation of a medication for the electronic exchange of health information between individuals, healthcare providers, and the My Health Record system infrastructure in Australia."
* ^purpose = "This profile defines medication representation requirements for a Clinical Note Document in Australia, ensuring consistent capture of medication details including brand and generic names for accurate and interoperable exchange of medication information across healthcare settings."
* . ^short = "Clinical Note Document Medication"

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
