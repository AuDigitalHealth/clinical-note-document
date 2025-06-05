Instance: ex-bundle-anne
InstanceOf: AUAgedCareClinNoteBundle
Usage: #example
Title: "Example Bundle - Aged Care Clinical Note Document"
Description: "An example of a document Bundle that conforms to the requirements of an Aged Care Clinical Note. This example is a representation of [Use Case 2](use-cases.html#author-clinical-note-document-with-a-pdf-attachment-in-a-gp-clinic-system)."

* meta.lastUpdated =  "2025-03-17T08:39:24+10:00"
* language = #en-AU
* identifier.system = "urn:ietf:rfc:4122"
* identifier.value = "urn:uuid:81958375-c074-4989-a275-cda500abff3e"
* type = #document
* timestamp = "2025-03-17T08:39:24+10:00"

// composition
* entry[0].fullUrl = "urn:uuid:3187f6f8-c8ba-484a-a6f8-7da91f78e727"
* entry[=].resource = 3187f6f8-c8ba-484a-a6f8-7da91f78e727

// receiving organization
* entry[+].fullUrl = "urn:uuid:c88e115a-4efd-4de5-be70-cabc24d51ced"
* entry[=].resource = c88e115a-4efd-4de5-be70-cabc24d51ced

// patient
* entry[+].fullUrl = "urn:uuid:c909bb7d-9040-4d14-9e43-5e16e0d00c14"
* entry[=].resource = c909bb7d-9040-4d14-9e43-5e16e0d00c14

// author practitioner role
* entry[+].fullUrl = "urn:uuid:e88b38af-f884-45fa-a792-faff0e9af5d2"
* entry[=].resource = e88b38af-f884-45fa-a792-faff0e9af5d2

// author practitioner
* entry[+].fullUrl = "urn:uuid:204ae814-b412-4c04-925b-a82e2c3a7943"
* entry[=].resource = 204ae814-b412-4c04-925b-a82e2c3a7943

// author organization and custodian
* entry[+].fullUrl = "urn:uuid:466e0daa-8b1d-4834-bc38-4e1fff95e339"
* entry[=].resource = 466e0daa-8b1d-4834-bc38-4e1fff95e339

// document reference
* entry[+].fullUrl = "urn:uuid:582d02c1-75e0-45b2-80bd-970bf95ea960"
* entry[=].resource = 582d02c1-75e0-45b2-80bd-970bf95ea960

// medication
* entry[+].fullUrl = "urn:uuid:a48ea4cb-30c9-4926-9231-8ef18965c659"
* entry[=].resource = a48ea4cb-30c9-4926-9231-8ef18965c659

// medication statement
* entry[+].fullUrl = "urn:uuid:55e5dc61-c7b6-40a6-9c3b-030d2459e81e"
* entry[=].resource = 55e5dc61-c7b6-40a6-9c3b-030d2459e81e



Instance: 3187f6f8-c8ba-484a-a6f8-7da91f78e727
InstanceOf: AUAgedCareClinNoteComposition
Usage: #inline

* extension[information-recipient].extension[type].valueCodeableConcept = $v3-participation-type#PRCP "primary information recipient"
* extension[information-recipient].extension[party].valueReference = Reference(urn:uuid:c88e115a-4efd-4de5-be70-cabc24d51ced)

* status = #final

* type.coding = $nctis-data-components-1#100.32054

* subject = Reference(urn:uuid:c909bb7d-9040-4d14-9e43-5e16e0d00c14)

* date = "2025-03-17T08:39:24+10:00"

* author = Reference(urn:uuid:e88b38af-f884-45fa-a792-faff0e9af5d2)

* title = "Progress Note for Mrs. Anne Thompson"

* custodian = Reference(urn:uuid:466e0daa-8b1d-4834-bc38-4e1fff95e339)

* section[sectionNarrative].title = "Note Narrative"
* section[sectionNarrative].text.status = #additional
* section[sectionNarrative].text.div = "
<div xmlns=\"http://www.w3.org/1999/xhtml\">
Placeholder section text.. patient seems to have high blood pressure so I am attaching some education materials from heart foundation
</div>
"

* section[sectionNarrative].text.div = "
<div xmlns=\"http://www.w3.org/1999/xhtml\">
Placeholder section text.. patient seems to have high blood pressure so I am attaching some education materials from heart foundation
</div>
"

* section[sectionNarrative].entry[attachment] = Reference(urn:uuid:582d02c1-75e0-45b2-80bd-970bf95ea960)

* section[sectionMedications].title = "Medications"
* section[sectionMedications].text.status = #additional
* section[sectionMedications].text.div = "
<div xmlns=\"http://www.w3.org/1999/xhtml\">
During the visit Dr Mayo ordered rosuvastatin during the visit.. this is not a prescription but a record of it.
</div>
"
* section[sectionMedications].entry[medicationStatement] = Reference(urn:uuid:55e5dc61-c7b6-40a6-9c3b-030d2459e81e)


Instance: c88e115a-4efd-4de5-be70-cabc24d51ced
InstanceOf: AUAgedCareClinNoteOrganization
Usage: #inline
* identifier[hpio].value = "8003626566707032"

* type.coding[0] = $sct#257652008 "Aged care facility"

* name = "Sunshine Aged Care Home"

* telecom[0].system = #phone
* telecom[=].value = "(03) 5550 4075"
* telecom[+].system = #email
* telecom[=].value = "reception-sunshine@example.com.au"
* telecom[=].use = #work

* address.type = #physical
* address.line = "123 Sunshine Blvd"
* address.city = "Brisbane"
* address.state = "QLD"
* address.postalCode = "4000"

Instance: c909bb7d-9040-4d14-9e43-5e16e0d00c14
InstanceOf: AUAgedCareClinNotePatient
Usage: #inline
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
* identifier[=].assigner = Reference(urn:uuid:c88e115a-4efd-4de5-be70-cabc24d51ced)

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


Instance: e88b38af-f884-45fa-a792-faff0e9af5d2
InstanceOf: AUAgedCareClinNotePractitionerRole
Usage: #inline
* identifier[medicareProvider].value = "1234561A"
* active = true
* practitioner = Reference(urn:uuid:204ae814-b412-4c04-925b-a82e2c3a7943)
* organization = Reference(urn:uuid:466e0daa-8b1d-4834-bc38-4e1fff95e339)
* telecom.system = #phone
* telecom.value = "0255507777"
* telecom.use = #work
* code = $sct#62247001 "General practitioner"

Instance: 204ae814-b412-4c04-925b-a82e2c3a7943
InstanceOf: AUAgedCareClinNotePractitioner
Usage: #inline
* identifier[hpii].value = "8003619900015717"

* identifier[+].type = $v2-0203-au#AHPRA "Australian Health Practitioner Regulation Agency Registration Number"
* identifier[=].type.text = "Ahpra Registration Number"
* identifier[=].system = "http://hl7.org.au/id/ahpra-registration-number"
* identifier[=].value = "MED0000932945"

* active = true

* name.family = "Mayo"
* name.given = "Helen"
* name.prefix = "Dr"

* telecom.system = #email
* telecom.value = "helen.mayo@bobrestermedical.example.com"
* telecom.use = #work

* address.use = #work
* address.line = "87 Western"
* address.city = "Brisbane"
* address.state = "QLD"
* address.postalCode = "4013"
* address.country = "AU"

* qualification.code = $v2-0360#MD "Doctor of Medicine"

Instance: 466e0daa-8b1d-4834-bc38-4e1fff95e339
InstanceOf: AUAgedCareClinNoteOrganization
Usage: #inline
* identifier.type = $v2-0203#XX
* identifier.type.text = "ABN"
* identifier.system = "http://hl7.org.au/id/abn"
* identifier.value = "12345678901"
* type = $sct#288565001 "Medical centre"
* type.text = "Medical Center"
* name = "Bobrester Medical Center"

* telecom[0].system = #email
* telecom[=].value = "info@bobrestermedical.example.com"
* telecom[=].use = #work
* telecom[+].system = #phone
* telecom[=].value = "(07) 5550 2427"
* telecom[=].use = #work

* address.type = #physical
* address.line = "87 Western"
* address.city = "Brisbane"
* address.state = "QLD"
* address.postalCode = "4013"
* address.country = "AU"

Instance: 582d02c1-75e0-45b2-80bd-970bf95ea960
InstanceOf: AUAgedCareClinNoteDocumentReference
Usage: #inline

* status = #current
* type = $loinc#77411-7 "Cardiology Education note"
* content.attachment.contentType = #application/pdf
* content.attachment.url = "https://assets.contentstack.io/v3/assets/blt8a393bb3b76c0ede/bltb991e38e5f923469/659c8651b177906d3ad0425c/Blood-pressure-brochure.pdf"
* content.attachment.title = "High blood pressure - Understanding and managing your blood pressure"


Instance: a48ea4cb-30c9-4926-9231-8ef18965c659
InstanceOf: AUAgedCareClinNoteMedication
Usage: #inline

* extension[genericName].valueString = "Rosuvastatin"
* extension[brandName].valueString = "Crestor"

* code.text = "Crestor 20mg tablet, 30 pack"
* manufacturer.display = "A. Menarini Australia Pty Ltd"
* form.text = "Tablet"
* ingredient.itemCodeableConcept.text = "Rosuvastatin"
* ingredient.strength.numerator.value = 20
* ingredient.strength.numerator.unit = "mg"
* ingredient.strength.denominator.value = 1
* ingredient.strength.denominator.unit = "unit"


Instance: 55e5dc61-c7b6-40a6-9c3b-030d2459e81e
InstanceOf: AUAgedCareClinNoteMedicationStatement
Usage: #inline

* status = #active
* medicationReference = Reference(urn:uuid:a48ea4cb-30c9-4926-9231-8ef18965c659)
* subject = Reference(urn:uuid:c909bb7d-9040-4d14-9e43-5e16e0d00c14) "Mrs. Anne Thompson"
* reasonCode = $sct#414416008 "H/O: hypercholesterolaemia"
* informationSource = Reference(urn:uuid:204ae814-b412-4c04-925b-a82e2c3a7943)
* dosage.timing.repeat.frequency = 3
* dosage.timing.repeat.period = 1
* dosage.timing.repeat.periodUnit = #wk
* dosage.timing.repeat.dayOfWeek[0] = #mon
* dosage.timing.repeat.dayOfWeek[+] = #wed
* dosage.timing.repeat.dayOfWeek[+] = #sat