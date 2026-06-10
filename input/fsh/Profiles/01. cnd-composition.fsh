Invariant: inv-01-narrative-or-medications-section
Description: "Composition must have either a sectionNarrative or a sectionMedications section."
* severity = #error
* expression = "section.where(code.coding.where(code = '61149-1').exists()).exists() or section.where(code.coding.where(code = '10160-0').exists()).exists()"

Invariant: inv-02-narrative-text-or-entry
Description: "section[sectionNarrative] must have either text or at least one entry with a DocumentReference."
* severity = #error
* expression = "section.where(code.coding.where(code = '61149-1').exists()).all(text.exists() or entry.resolve().ofType(DocumentReference).exists())"

Profile: CND_Composition
Parent: ClinicalDocumentComposition
Id: cnd-composition
Title: "CND Composition"
Description: "This profile specialises the [FHIR Clinical Document Composition Profile](https://build.fhir.org/ig/HL7/fhir-clinical-document/StructureDefinition-clinical-document-composition.html) for the purposes of a Clinical Note Document in Australia. All the guidelines and conformance requirements defined of the FHIR Clinical Document Composition apply."

* ^purpose = "This profile defines the composition structure for a Clinical Note Document in Australia, ensuring consistent organisation of clinical note content including narrative sections and medication information for exchange between healthcare providers."
* . ^short = "Clinical Note Document Composition"

* obeys inv-01-narrative-or-medications-section
* obeys inv-02-narrative-text-or-entry

* extension[information-recipient] 1..*

* extension[information-recipient].extension[type].valueCodeableConcept from InformationRecipientTypeVS (required)

* extension[information-recipient].extension[party].valueReference ^short = "If Practitioner details are known, use PractitionerRole profile. Otherwise, use the Organization profile."
* extension[information-recipient].extension[party].valueReference only Reference(CND_Organization or CND_Department or CND_PractitionerRole)

* type  = $nctis-data-components-1#100.32054

* category contains ClinicalNoteCategory 0..1 MS
* category[ClinicalNoteCategory] ^short = "Clinical Note Document"
* category[ClinicalNoteCategory] = $nctis-data-components-1#100.32053
* category[ClinicalNoteCategory].text = "Residential Care Clinical Document"

* subject only Reference(CND_Patient)

* author ^short = "If Practitioner details are known, use PractitionerRole profile. Otherwise, use the Organization profile."
* author 1..1
* author only Reference(CND_Organization or CND_PractitionerRole)

* custodian only Reference(CND_Organization)

* section ^slicing.discriminator[0].type = #pattern
* section ^slicing.discriminator[=].path = "code"
* section ^slicing.ordered = false
* section ^slicing.rules = #open
* section ^short = "Sections composing the Clinical Note Document."
* section ^definition = "The root of the sections that make up the Clinical Note Document composition."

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
* section[sectionNarrative].entry[attachment] only Reference(CND_DocumentReference)

* section[sectionMedications].text 1..1
* section[sectionMedications] ^short = "Medications Section"
* section[sectionMedications] ^definition = "The medications section details current and/or past medications taken by the patient. This is not a prescription or a legally recognised medicine chart."

* section[sectionMedications].code = $loinc#10160-0
* section[sectionMedications].entry only Reference(CND_MedicationStatement)
* section[sectionMedications].entry
* section[sectionMedications].entry ^slicing.discriminator[0].type = #profile
* section[sectionMedications].entry ^slicing.discriminator[=].path = "resolve()"
* section[sectionMedications].entry ^slicing.rules = #open
* section[sectionMedications].entry ^short = "Medication statements that are relevant to this section."
* section[sectionMedications].entry ^definition = "The medications section may include any number of relevant medication statements"
* section[sectionMedications].entry contains medicationStatement 0..* MS
* section[sectionMedications].entry[medicationStatement] only Reference(CND_MedicationStatement)


