Instance: ex-patient-anne
InstanceOf: AUAgedCareClinNotePatient
Usage: #example
Title: "Example Patient - Anne Thompson"
Description: "An example of an aged care patient, Anne Thompson, that conforms to the [AU Aged Care Clinical Note - Patient](StructureDefinition-au-aged-care-clin-note-patient.html). Anne lives at [Sunshine Residential Aged Care Home](Organization-ex-organization-sunshine-acrh.html)."

* extension[indigenousStatus].valueCoding = $australian-indigenous-status-cs#1 "Aboriginal but not Torres Strait Islander origin"

* extension[informalCarer].extension[indicator].valueCodeableConcept = $au-informal-carer-existence-indicator-cs#1 "Yes"
* extension[informalCarer].extension[carer].valueReference.display = "Carer Display Name"

* extension[genderIdentity].extension[value].valueCodeableConcept = $sct#446141000124107 "Identifies as female gender"

* extension[recordedSexOrGender].extension[value].valueCodeableConcept = $administrative-gender#female "Female"

* identifier[0].extension[0].url = "http://hl7.org.au/fhir/StructureDefinition/ihi-status"
* identifier[=].extension[=].valueCoding = $ihi-status-1#active "active"
* identifier[=].extension[+].url = "http://hl7.org.au/fhir/StructureDefinition/ihi-record-status"
* identifier[=].extension[=].valueCoding = $ihi-record-status-1#verified "verified"
* identifier[=].type = $v2-0203#NI "National unique individual identifier"
* identifier[=].type.text = "IHI"
* identifier[=].system = "http://ns.electronichealth.net.au/id/hi/ihi/1.0"
* identifier[=].value = "8003608833357361"

* identifier[+].type = $v2-0203#MC "Patient's Medicare Number"
* identifier[=].type.text = "Medicare Number"
* identifier[=].system = "http://ns.electronichealth.net.au/id/medicare-number"
* identifier[=].value = "32788511952"
* identifier[=].period.end = "2019-05"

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
* name.text = "Mrs. Anne Thompson"
* name.family = "Thompson"
* name.given = "Anne"
* name.prefix = "Mrs"
* name.use = #usual
* name.family = "Thompson"
* name.given = "Anne"

* gender = #female

* birthDate.extension[DateAccuracyIndicator].valueCoding = $date-accuracy-indicator-1#AAE
* birthDate = "1954-10-11"

