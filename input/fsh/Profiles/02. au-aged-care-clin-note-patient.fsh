Invariant: FamilyNameLength
Description: "Family name must be between 1 and 40 characters, allowing the alphabetic and numeric character sets (including special characters), and may contain blank characters as per METeOR id 613331"
* severity = #warning
* expression = "Patient.name.family.matches('^.{1,40}$')"

Invariant: GivenNameLength
Description: "Given name must be between 1 and 40 characters, allowing the alphabetic and numeric character sets (including special characters), and may contain blank characters as per METeOR id 613340"
* severity = #warning
* expression = "Patient.name.given.matches('^.{1,40}$')"

Profile: AUAgedCareClinNotePatient
Parent: AUCorePatient
Id: au-aged-care-clin-note-patient
Title: "AU Aged Care Clinical Note - Patient"
Description: "This profile defines a patient who is a resident or a consumer of Aged Care Clinical Note."
* . ^short = "Identification details for the patient"
* obeys FamilyNameLength
* obeys GivenNameLength

* extension contains
    au-informal-carer-existence-indicator named AUInformalCarerExistenceIndicator 0..*

* extension[PGenderIdentity] 1..
* extension[PGenderIdentity] ^short = "Patient's gender"
* extension[PGenderIdentity].extension[value].valueCodeableConcept from GenderIdentity (preferred)
* extension[AustralianIndigenousStatus] ^short = "Patient's indigenous status"
* extension[AUInformalCarerExistenceIndicator] ^short = "Patient's informal carer existence indicator"
* extension[AUInformalCarerExistenceIndicator].valueCoding from AUInformalCarerExistenceIndicatorValueSet (required)

* extension[indigenousStatus] 1..1
* extension[PGenderIdentity] 1..

* identifier 1..
* identifier ^short = "Patient's identifiers"
* name 1..*
* name ^slicing.discriminator.type = #value
* name ^slicing.discriminator.path = "use"
* name ^slicing.rules = #open
* name contains preferredlName 0..1
* name[preferredlName].use = #usual (exactly)
* name.family 1..
* name.family ^short = "Patient's family name"
* name.given ^short = "Patient's given name"
* gender ^short = "Patient's sex (male | female | other | unknown)"
* gender ^definition = "Patient's sex"
* birthDate ^short = "Patient's date of birth"
* birthDate.extension[DateAccuracyIndicator] ^short = "Patient's date of birth accuracy indicator"
* birthDate.extension[DateAccuracyIndicator] 0.. 



