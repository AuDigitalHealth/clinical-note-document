Invariant: inv-01-family-name-length-not-absent
Description: "Family name must be between 1 and 40 characters if data-absent-reason is not present, allowing the alphabetic and numeric character sets (including special characters), and may contain blank characters as per METeOR id 613331"
* severity = #warning
* expression = "Patient.name.family.extension('http://hl7.org/fhir/StructureDefinition/data-absent-reason').exists().not() implies Patient.name.family.matches('^.{1,40}$')"

Invariant: inv-02-given-name-length-if-not-absent
Description: "Given name must be between 1 and 40 characters if data-absent-reason is not present, allowing the alphabetic and numeric character sets (including special characters), and may contain blank characters as per METeOR id 613331"
* severity = #warning
* expression = "Patient.name.given.extension('http://hl7.org/fhir/StructureDefinition/data-absent-reason').exists().not() implies Patient.name.given.matches('^.{1,40}$')"

Profile: CND_Patient
Parent: AUCorePatient
Id: cnd-patient
Title: "CND Patient"
Description: "This profile constrains [AU Core Patient](https://hl7.org.au/fhir/core/StructureDefinition-au-core-patient.html) to meet the requirements of this Implementation Guide for a patient or consumer. Implementers are highly encouraged to review AU Core Patient profile before using this profile. This profile defines a patient or a consumer of Clinical Note Document. "

* ^purpose = "This profile defines patient identification and demographic requirements for a Clinical Note Document in Australia, ensuring consistent capture of consumer details including name and identity information for clinical note exchange across healthcare settings."
* . ^short = "Clinical Note Document Patient"

* obeys inv-01-family-name-length-not-absent
* obeys inv-02-given-name-length-if-not-absent

* extension contains
    InformalCarer named informalCarer 0..1

* extension[sexParameterForClinicalUse] MS

* extension[informalCarer] ^short = "Patient's informal carer information"
* extension[genderIdentity] 1..*
* extension[indigenousStatus] 1..1

* name ^slicing.discriminator.type = #value
* name ^slicing.discriminator.path = "use"
* name ^slicing.rules = #open
* name contains preferredName 0..1
* name[preferredName].use = #usual (exactly)
* name.family 1..1
* name.family ^short = "Patient's family name"
* name.given ^short = "Patient's given name"

* birthDate 1..1
* birthDate ^short = "Patient's date of birth"
* birthDate.extension[accuracyIndicator] ^short = "Patient's date of birth accuracy indicator"

