Invariant: NarrativeOrMedicationsSection
Description: "Composition must have either a sectionNarrative or a sectionMedications section."
* severity = #error
* expression = "section.where(code.coding.code = '61149-1').exists() or section.where(code.coding.code = '10160-0').exists()"

Invariant: NarrativeTextOrEntry
Description: "section[sectionNarrative] must have either text or at least one entry with a DocumentReference."
* severity = #error
* expression = "section.where(code.coding.code = '61149-1').all(text.exists() or entry.resolve().ofType(DocumentReference).exists())"

Profile: AUAgedCareClinNoteComposition
Parent: ClinicalDocumentComposition
Id: au-aged-care-clin-note-composition
Title: "AU Aged Care Clinical Note Document - Composition"
Description: "This profile specialises the [FHIR Clinical Document Composition Profile](https://build.fhir.org/ig/HL7/fhir-clinical-document/StructureDefinition-clinical-document-composition.html) for the purposes of an Aged Care Clinical Note Document in Australia. All the guidelines and conformance requirements defined of the FHIR Clinical Document Composition apply."

* . ^short = "Australian Aged Care Clinical Note Document Composition"

* obeys NarrativeOrMedicationsSection
* obeys NarrativeTextOrEntry

* extension[information-recipient] 1..*

* extension[information-recipient].extension[type].valueCodeableConcept from InformationRecipientTypeVS (required)

* extension[information-recipient].extension[party].valueReference ^short = "If Practitioner details are known, use PractitionerRole profile. Otherwise, use the Organisation profile."
* extension[information-recipient].extension[party].valueReference only Reference(AUAgedCareClinNoteOrganization or AUAgedCareClinNoteDepartment or AUAgedCareClinNotePractitionerRole)

* type  = $nctis-data-components-1#100.32054

* category contains agedCareClinicalNoteCategory 0..1 MS
* category[agedCareClinicalNoteCategory] ^short = "Aged Care Clinical Note Document"
* category[agedCareClinicalNoteCategory].coding  = $nctis-data-components-1#100.32053
* category[agedCareClinicalNoteCategory].text = "Aged and Residential Care Clinical Document"
* category[clinicalnotecategory].text = "Clinical Note Document"


* subject only Reference(AUAgedCareClinNotePatient)

* author ^short = "If Practitioner details are known, use PractitionerRole profile. Otherwise, use the Organisation profile."
* author 1..1
* author only Reference(AUAgedCareClinNoteOrganization or AUAgedCareClinNotePractitionerRole)

* custodian only Reference(AUAgedCareClinNoteOrganization)

* section ^slicing.discriminator[0].type = #pattern
* section ^slicing.discriminator[=].path = "code"
* section ^slicing.ordered = false
* section ^slicing.rules = #open
* section ^short = "Sections composing the aged care clinical note document."
* section ^definition = "The root of the sections that make up the aged care clinical note document composition."

* section.extension contains $section-note named section-note 0..1
* section.extension[section-note] ^short = "Additional notes that apply to the section (but not to a specific resource)."
* section.extension[section-note] ^definition = "Additional notes that apply to the section (but not to a specific resource)."

* section contains
    sectionNarrative 0..1 MS and
    sectionMedications 0..1 MS

* section[sectionNarrative] ^short = "Narrative Section"
* section[sectionNarrative] ^definition = "The narrative section details relevant clinical data for the identified patient."

* section[sectionNarrative].text 0..1
* section[sectionNarrative].code = $loinc#61149-1
* section[sectionNarrative].entry only Reference(DocumentReference)
* section[sectionNarrative].entry
* section[sectionNarrative].entry ^slicing.discriminator[0].type = #profile
* section[sectionNarrative].entry ^slicing.discriminator[=].path = "resolve()"
* section[sectionNarrative].entry ^slicing.rules = #open
* section[sectionNarrative].entry ^short = "Attachments that are relevant to this section."
* section[sectionNarrative].entry ^definition = "The narrative section may be supported by any number of attachments in any format"
* section[sectionNarrative].entry contains attachment 0..* MS
* section[sectionNarrative].entry[attachment] only Reference(AUAgedCareClinNoteDocumentReference)

* section[sectionMedications].text 1..1
* section[sectionMedications] ^short = "Medications Section"
* section[sectionMedications] ^definition = "The medications section details current and/or past medications taken by the patient. This is not a prescription or a legally recognised medicine chart."

* section[sectionMedications].code = $loinc#10160-0
* section[sectionMedications].entry only Reference(MedicationStatement)
* section[sectionMedications].entry
* section[sectionMedications].entry ^slicing.discriminator[0].type = #profile
* section[sectionMedications].entry ^slicing.discriminator[=].path = "resolve()"
* section[sectionMedications].entry ^slicing.rules = #open
* section[sectionMedications].entry ^short = "Medication statements that are relevant to this section."
* section[sectionMedications].entry ^definition = "The medications section may include any number of relevant medication statements"
* section[sectionMedications].entry contains medicationStatement 0..* MS
* section[sectionMedications].entry[medicationStatement] only Reference(AUAgedCareClinNoteMedicationStatement)


