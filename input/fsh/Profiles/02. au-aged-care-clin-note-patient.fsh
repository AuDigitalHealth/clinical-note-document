Profile: AUAgedCareClinNotePatient
Parent: AUCorePatient
Id: au-aged-care-clin-note-patient
Title: "AU Aged Care Clinical Note - Patient"
Description: "This profile defines a patient who is a resident or a consumer of Aged Care Clinical Note."

* ^status = #draft
* ^experimental = false
* ^publisher = "Australian Digital Health Agency"
* ^date = "2025-03-04"
* ^contact.telecom.system = #email
* ^contact.telecom.value = "help@digitalhealth.gov.au"
* ^copyright = "Copyright © 2025 Australian Digital Health Agency - All rights reserved. This content is licensed under a Creative Commons Attribution 4.0 International License. See https://creativecommons.org/licenses/by/4.0/."

* . ^short = "Identification details for the patient"
* obeys inv-cn-01
* obeys inv-cn-02

* extension contains
    au-aged-care-clin-note-preferred-name named AUAgedCareClinNotePreferredName 0..* and
    individual-genderIdentity named PGenderIdentity 1.. and
    indigenous-status named AustralianIndigenousStatus 1.. and
    au-informal-carer-existence-indicator named AUInformalCarerExistenceIndicator 0..*

* extension[AUAgedCareClinNotePreferredName] ^short = "Patient's preferred name"

* extension[PGenderIdentity] ^short = "Patient's gender"
* extension[PGenderIdentity].extension[value].valueCodeableConcept from gender-identity (required)

* extension[AustralianIndigenousStatus] ^short = "Patient's indigenous status"

* extension[AUInformalCarerExistenceIndicator] ^short = "Patient's informal carer existence indicator"
* extension[AUInformalCarerExistenceIndicator].valueCoding from AUInformalCarerExistenceIndicatorValueSet (required)

* identifier 1..
* identifier ^short = "Patient's identifiers"
* name 1..
* name.family 1..
* name.family ^short = "Patient's family name"
* name.given 1..
* name.given ^short = "Patient's given name"
* gender from http://hl7.org/fhir/ValueSet/administrative-gender
* gender ^short = "male | female | other | unknown"
* gender ^definition = "Patient's sex"
* birthDate ^short = "Patient's date of birth"
* birthDate.extension contains
    date-accuracy-indicator named DateAccuracyIndicator 1..
* birthDate.extension[DateAccuracyIndicator] ^short = "Patient's date of birth accuracy indicator"

Invariant: inv-cn-01
Description: "The maximum character length of the family name should be 40 characters as per METeOR id 613331"
* severity = #warning
* expression = "Patient.name.family.matches('^[a-zA-Z0-9]{0,40}$')"

Invariant: inv-cn-02
Description: "The maximum character length of the given name should be 40 characters as per METeOR id 613340"
* severity = #warning
* expression = "Patient.name.given.matches('^[a-zA-Z0-9]{0,40}$')"

