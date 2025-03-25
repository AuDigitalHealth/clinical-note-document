Instance: au-aged-care-clin-note-bundle-ex1
InstanceOf: AUAgedCareClinNoteBundle
Usage: #example
Title: "AU Aged Care Clinical Note - Example Document Bundle"
Description: "A complete example of a document Bundle that conforms to the requirements of an Aged Care Clinical Note"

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


Instance: 3187f6f8-c8ba-484a-a6f8-7da91f78e727
InstanceOf: AUAgedCareClinNoteComposition
Usage: #inline

* extension[information-recipient].extension[type].valueCodeableConcept = $v3-participation-type#PRCP "primary information recipient"
* extension[information-recipient].extension[party].valueReference = Reference(urn:uuid:c88e115a-4efd-4de5-be70-cabc24d51ced)

* status = #final

* type.coding = $loinc#11506-3 "Progress note"

* subject = Reference(urn:uuid:c909bb7d-9040-4d14-9e43-5e16e0d00c14)

* date = "2025-03-17T08:39:24+10:00"

* author = Reference(urn:uuid:e88b38af-f884-45fa-a792-faff0e9af5d2)

* title = "Progress Note for Mrs. Anne Thompson"

* custodian = Reference(urn:uuid:466e0daa-8b1d-4834-bc38-4e1fff95e339)

* section[sectionNarrative].title = "Medical Synopsis"
* section[sectionNarrative].text.status = #additional
* section[sectionNarrative].text.div = "
<div xmlns=\"http://www.w3.org/1999/xhtml\">
Placeholder section text
</div>
"


Instance: c88e115a-4efd-4de5-be70-cabc24d51ced
InstanceOf: AUAgedCareClinNoteOrganization
Usage: #inline
* identifier[hpio].value = "8003626566707032"
* type.coding[0] = $sct#257652008 "Aged care facility"
* name = "Example Aged Care Facility"
* telecom[0].system = #phone
* telecom[=].value = "(03) 5550 4075"
* telecom[+].system = #email
* telecom[=].value = "reception@example.com.au"
* telecom[=].use = #work
* address.type = #physical
* address.line = "175 Liverpool Street"
* address.city = "Sydney"
* address.state = "NSW"
* address.postalCode = "2000"
* address.country = "AU"

Instance: c909bb7d-9040-4d14-9e43-5e16e0d00c14
InstanceOf: AUAgedCareClinNotePatient
Usage: #inline
* extension[indigenousStatus].valueCoding = $australian-indigenous-status-cs#1 "Aboriginal but not Torres Strait Islander origin"
* extension[informalCarer].extension[indicator].valueCodeableConcept = $au-informal-carer-existence-indicator-cs#1 "Yes"
* extension[informalCarer].extension[carer].valueReference.display = "Mr. John Doe (Brother)"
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
* telecom.value = "helen.mayo@downunderhospital.example.com"
* telecom.use = #work
* address.use = #work
* address.line = "3 McGregor Street"
* address.city = "Blacktown"
* address.state = "NSW"
* address.postalCode = "2148"
* address.country = "Australia"
* qualification.identifier.type = $v2-0203-au#AHPRA "Australian Health Practitioner Regulation Agency Registration Number"
* qualification.identifier.type.text = "Ahpra Registration Number"
* qualification.identifier.system = "http://hl7.org.au/id/ahpra-registration-number"
* qualification.identifier.value = "MED0000932846"
* qualification.code = $1220.0#253917 "Diagnostic and Interventional Radiologist"
* qualification.code.text = "Diagnostic radiology"
* qualification.issuer.display = "Ahpra"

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
* address.line = "87 Western Esp"
* address.city = "Tindal RAAF"
* address.state = "QLD"
* address.postalCode = "4655"
* address.country = "AU"




