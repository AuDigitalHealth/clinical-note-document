Instance: ex-patient-smith
InstanceOf: AUAgedCareClinNotePatient
Usage: #example
Title: "Example Patient - Smith"
Description: "An example of an aged care patient, Smith, that conforms to the [AU Aged Care Clinical Note - Patient](StructureDefinition-au-aged-care-clin-note-patient.html). Smith lives at [Sunshine Residential Aged Care Home](Organization-ex-organization-sunshine-acrh.html)."

* extension[indigenousStatus].valueCoding = $australian-indigenous-status-cs#3 "Both Aboriginal and Torres Strait Islander origin"

* extension[informalCarer].extension[indicator].valueCodeableConcept = $au-informal-carer-existence-indicator-cs#1 "Yes"
* extension[informalCarer].extension[carer].valueReference.display = "Carer Display Name"

* extension[genderIdentity].extension[value].valueCodeableConcept = $sct#446151000124109 "Male gender identity"

* extension[sexForClinicalUse].extension[value].valueCodeableConcept = $sex-parameter-for-clinical-use#male-typical "Apply male-typical setting or reference range"
* extension[sexForClinicalUse].extension[period].valuePeriod.start = "2000-01-01"
* extension[sexForClinicalUse].extension[period].valuePeriod.end = "2025-06-05"
* extension[sexForClinicalUse].extension[comment].valueString = "Based on recent clinical assessment"
* extension[sexForClinicalUse].extension[supportingInfo].valueCodeableConcept = $loinc#LA33-6 "Yes"

* identifier[0].extension[0].url = "http://hl7.org.au/fhir/StructureDefinition/ihi-status"
* identifier[=].extension[=].valueCoding = $ihi-status-1#active "active"
* identifier[=].extension[+].url = "http://hl7.org.au/fhir/StructureDefinition/ihi-record-status"
* identifier[=].extension[=].valueCoding = $ihi-record-status-1#verified "verified"
* identifier[=].type = $v2-0203#NI "National unique individual identifier"
* identifier[=].type.text = "IHI"
* identifier[=].system = "http://ns.electronichealth.net.au/id/hi/ihi/1.0"
* identifier[=].value = "8003608333647261"

* identifier[+].type = $v2-0203#MC "Patient's Medicare Number"
* identifier[=].type.text = "Medicare Number"
* identifier[=].system = "http://ns.electronichealth.net.au/id/medicare-number"
* identifier[=].value = "88788511953"
* identifier[=].period.end = "2018-07"

* identifier[+].type = $v2-0203#MR "Medical record number"
* identifier[=].type.text = "Medical Record Number"
* identifier[=].system = "urn:oid:2.16.840.1.113883.19.5"
* identifier[=].value = "123456"
* identifier[=].assigner = Reference(Organization/ex-organization-sunshine-acrh)

* address.use = #home
* address.line = "123 Sunshine Blvd"
* address.city = "Brisbane"
* address.state = "QLD"
* address.postalCode = "4000"

* name.use = #official
* name.family = "Smith"
* name.given.extension.url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* name.given.extension.valueCode = #unknown
* name.prefix = "Mr"
* name.use = #usual

* gender = #male

* birthDate.extension[DateAccuracyIndicator].valueCoding = $date-accuracy-indicator-1#AAE
* birthDate = "1985-10-18"

