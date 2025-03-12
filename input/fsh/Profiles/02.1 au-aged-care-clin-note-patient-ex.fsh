Instance: au-aged-care-clin-note-patient-ex
InstanceOf: AUAgedCareClinNotePatient
Usage: #example
Title: "AU Aged Care Clinical Note - Anne Thompson"
Description: "An example of patient Anne Thompson with IHI, Medicare number and Medical record number"
* extension[AustralianIndigenousStatus].valueCoding = $australian-indigenous-status-cs#1 "Aboriginal but not Torres Strait Islander origin"
* extension[AUInformalCarerExistenceIndicator].valueCoding = $au-informal-carer-existence-indicator-cs#1 "Yes"
// * extension[PGenderIdentity].extension.url = "value"
* extension[PGenderIdentity].extension[value].valueCodeableConcept = $sct#446141000124107 "Identifies as female gender (finding)"
* extension[PGenderIdentity].url = "http://hl7.org/fhir/StructureDefinition/individual-genderIdentity"

* identifier.extension[IHIStatus].valueCoding = $ihi-status-1#active
* identifier[=].extension[IHIRecordStatus].valueCoding = $ihi-record-status-1#verified "verified"
* identifier[=].type = $v2-0203#NI
* identifier[=].type.text = "IHI"
* identifier[=].system = "http://ns.electronichealth.net.au/id/hi/ihi/1.0"
* identifier[=].value = "8003608000228445"
* identifier[+].type = $v2-0203#MC
* identifier[=].type.text = "Medicare Number"
* identifier[=].system = "http://ns.electronichealth.net.au/id/medicare-number"
* identifier[=].value = "6951449601"
* identifier[+].type = $v2-0203#MR "Medical record number"
* identifier[=].type.text = "Medical Record Number"
* identifier[=].system = "http://ns.electronichealth.net.au/id/hpio-scoped/medicalrecord/1.0/8003621566684455"
* identifier[=].value = "123456"
* identifier[=].assigner.display = "NSW Example Hospital"
* name.use = #official
* name.text = "Mrs. Anne Thompson"
* name.family = "Thompson"
* name.given = "Anne"
* name.prefix = "Mrs"
* name.use = #usual
* name.family = "Thompson"
* name.given = "Anne"
* gender = #female
* birthDate.extension[DateAccuracyIndicator].valueCoding = $date-accuracy-indicator-1#AAE
* birthDate = "1978-10-11"