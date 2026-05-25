Invariant: FamilyNameLengthNotAbsent
Description: "Family name must be between 1 and 40 characters if data-absent-reason is not present, allowing the alphabetic and numeric character sets (including special characters), and may contain blank characters as per METeOR id 613331"
* severity = #warning
* expression = "Patient.name.family.extension('http://hl7.org/fhir/StructureDefinition/data-absent-reason').exists().not() implies Patient.name.family.matches('^.{1,40}$')"

Invariant: GivenNameLengthIfNotAbsent
Description: "Given name must be between 1 and 40 characters if data-absent-reason is not present, allowing the alphabetic and numeric character sets (including special characters), and may contain blank characters as per METeOR id 613331"
* severity = #warning
* expression = "Patient.name.given.extension('http://hl7.org/fhir/StructureDefinition/data-absent-reason').exists().not() implies Patient.name.given.matches('^.{1,40}$')"

Profile: AUAgedCareClinNotePatient
Parent: AUCorePatient
Id: au-aged-care-clin-note-patient
Title: "AU Aged Care Clinical Note Document - Patient"
Description: "This profile defines a patient who is a resident or a consumer of Aged Care Clinical Note Document."

* . ^short = "Australian Aged Care Clinical Note Document Patient"

* obeys FamilyNameLengthNotAbsent
* obeys GivenNameLengthIfNotAbsent

* extension contains
    AUInformalCarer named informalCarer 0..1 and
    PatSexParameterForClinicalUse named sexForClinicalUse 0..1 MS   

* extension[informalCarer] ^short = "Patient's informal carer information"
* extension[genderIdentity] 1..*
* extension[indigenousStatus] 1..1

* name ^slicing.discriminator.type = #value
* name ^slicing.discriminator.path = "use"
* name ^slicing.rules = #open
* name contains preferredlName 0..1
* name[preferredlName].use = #usual (exactly)
* name.family 1..1
* name.family ^short = "Patient's family name"
* name.given ^short = "Patient's given name"

* birthDate 1..1
* birthDate ^short = "Patient's date of birth"
* birthDate.extension[accuracyIndicator] ^short = "Patient's date of birth accuracy indicator"

