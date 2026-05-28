Instance: ex-organization-bobrester
InstanceOf: AUAgedCareClinNoteOrganization
Usage: #example
Title: "Example Organization - Bobrester Medical Center"
Description: "An example of an organization, Bobrester Medical Center, that conforms to [AU Aged Care Clinical Note Document - Organization](StructureDefinition-au-aged-care-clin-note-organization.html) profile. Bobrester Medical Center is where [Dr Mayo](Practitioner-ex-practitioner-helen.html) practices as a GP."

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
