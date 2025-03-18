Instance: au-aged-care-clin-note-practitionerrole-ex
InstanceOf: AUAgedCareClinNotePractitionerRole
Usage: #example
Title: "AU Aged Care Clinical Note - PractitionerRole example"
Description: "An example of a practitionerrole with Medicare provider number."
* identifier[medicareProvider].value = "1234561A"
* active = true
* practitioner = Reference(Practitioner/example-aged-care-practitioner)
* organization = Reference(Organization/example-aged-care-facility)
* telecom.system = #phone
* telecom.value = "0255507777"
* telecom.use = #work