// good example that can be used
// Tarek didn't have time to put it in a complete end to end scenario
// so commented for now

/*Instance: ex-patient-john
InstanceOf: AUAgedCareClinNotePatient
Usage: #example
Title: "Example Patient - John Peterson"
Description: "An example of an aged care patient, John Peterson, that conforms to the [AU Aged Care Clinical Note Document - Patient](StructureDefinition-au-aged-care-clin-note-patient.html)."

* extension[indigenousStatus].valueCoding = $australian-indigenous-status-cs#9 "Not stated/inadequately described"
* extension[informalCarer].extension[indicator].valueCodeableConcept = $au-informal-carer-existence-indicator-cs#2 "No"
* extension[genderIdentity].extension[value].valueCodeableConcept = $sct#446151000124109 "Male gender identity"
* extension[recordedSexOrGender].extension[value].valueCodeableConcept = $administrative-gender#male "Male"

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
* identifier[=].system = "http://example.aged-care-facility.org.au/cis"
* identifier[=].value = "123456"
* identifier[=].assigner = Reference(Organization/ex-org-green)

* name.family = "John"
* name.given = "Peterson"

* telecom.system = #email
* telecom.value = "jpeterson@amail.example.com"
* telecom.use = #work

* birthDate = "1985-10-14"

* address.use = #home
* address.line = "31 Pacquola Street"
* address.city = "Blacktown"
* address.state = "NSW"
* address.postalCode = "2148"
* address.country = "Australia"*/