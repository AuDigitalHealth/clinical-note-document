Instance: ex-practitioner-helen
InstanceOf: AUAgedCareClinNotePractitioner
Usage: #example
Title: "Example Practitioner - Dr Helen Mayo"
Description: "An example of a practitioner, Dr Helen Mayo, that conforms to [AU Aged Care Clinical Note Document - Practitioner](StructureDefinition-au-aged-care-clin-note-practitioner.html) profile. Dr Mayo practices at the [Bobrester Medical Center](Organization-ex-organization-bobrester.html) as a GP and visit [Sunshine Residential Aged Care Home](Organization-ex-organization-sunshine-acrh.html) on regular basis."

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