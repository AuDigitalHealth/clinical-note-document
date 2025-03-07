Alias: $australian-indigenous-status-cs = https://healthterminologies.gov.au/fhir/CodeSystem/australian-indigenous-status-1
Alias: $au-informal-carer-existence-indicator-cs = http://ns.electronichealth.net.au/fhir/cn/CodeSystem/au-informal-carer-existence-indicator-cs
Alias: $sct = http://snomed.info/sct
Alias: $ihi-status-1 = https://healthterminologies.gov.au/fhir/CodeSystem/ihi-status-1
Alias: $ihi-record-status-1 = https://healthterminologies.gov.au/fhir/CodeSystem/ihi-record-status-1
Alias: $v2-0203 = http://terminology.hl7.org/CodeSystem/v2-0203
Alias: $date-accuracy-indicator-1 = https://healthterminologies.gov.au/fhir/CodeSystem/date-accuracy-indicator-1

Instance: au-aged-care-clin-note-patient-ex
InstanceOf: Patient
Usage: #example
* meta.profile = "http://ns.electronichealth.net.au/fhir/cn/StructureDefinition/au-aged-care-clin-note-patient"
* extension[AustralianIndigenousStatus].valueCoding = $australian-indigenous-status-cs#1 "Aboriginal but not Torres Strait Islander origin"
* extension[AUInformalCarerExistenceIndicator].valueCoding = $au-informal-carer-existence-indicator-cs#1 "Yes"

* extension[+].extension.url = "value"
* extension[=].extension.valueCodeableConcept = $sct#446141000124107 "Identifies as female gender (finding)"
* extension[=].url = "http://hl7.org/fhir/StructureDefinition/individual-genderIdentity"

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