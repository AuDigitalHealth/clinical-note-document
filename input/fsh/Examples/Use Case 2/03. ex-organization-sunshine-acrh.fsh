Instance: ex-organization-sunshine-acrh
InstanceOf: AUAgedCareClinNoteOrganization
Usage: #example
Title: "Example Organization - Sunshine Care Home"
Description: "An example of a care facility, Sunshine Care Home, that conforms to [AU Clinical Note Document - Organization](StructureDefinition-au-aged-care-clin-note-organization.html) profile. Sunshine Care Home is where (Mrs. Anne Thompson)[Patient-ex-patient-anne.html] resides and where [Dr Mayo](Practitioner-ex-practitioner-helen.html) attends on regular basis."

* identifier[hpio].value = "8003626566707032"

* type.coding[0] = $sct#257652008 "Care facility"

* name = "Sunshine Care Home"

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