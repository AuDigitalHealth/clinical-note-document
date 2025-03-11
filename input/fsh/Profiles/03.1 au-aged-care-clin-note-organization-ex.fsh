Instance: example-aged-care-facility
InstanceOf: AUAgedCareClinNoteOrganization
Usage: #example
Title: "Example Aged Care Facility"
Description: "An example Aged Care Facility that conforms to [AU Aged Care Clinical Note - Organization](StructureDefinition-au-aged-care-clin-note-organization.html) profile."

* identifier[0].type = $v2-0203#NOI "National Organisation Identifier"
* identifier[=].type.text = "HPI-O"
* identifier[=].system = "http://ns.electronichealth.net.au/id/hi/hpio/1.0"
* identifier[=].value = "8003626566707032"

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