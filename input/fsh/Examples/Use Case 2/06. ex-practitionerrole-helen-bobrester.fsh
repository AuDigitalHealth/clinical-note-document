Instance: ex-practitionerrole-helen-bobrester
InstanceOf: AUAgedCareClinNotePractitionerRole
Usage: #example
Title: "Example PractitionerRole - Dr Mayo GP at Bobrester Medical Center"
Description: "An example of a PractitionerRole that conforms to [AU Aged Care Clinical Note Document - PractitionerRole](StructureDefinition-au-aged-care-clin-note-practitionerrole.html). It represent [Dr Mayo](Practitioner-ex-practitioner-helen.html) practicing as a GP at the [Bobrester Medical Center](Organization-ex-organization-bobrester.html)."

* identifier[medicareProvider].value = "1234561A"
* active = true
* practitioner = Reference(Practitioner/ex-practitioner-helen)
* organization = Reference(Organization/ex-organization-bobrester)
* telecom.system = #phone
* telecom.value = "0255507777"
* telecom.use = #work
* code = $sct#62247001 "General practitioner"