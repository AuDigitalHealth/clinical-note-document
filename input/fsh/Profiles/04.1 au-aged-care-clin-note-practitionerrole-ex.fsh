Alias: $v2-0203 = http://terminology.hl7.org.au/CodeSystem/v2-0203

Instance: au-aged-care-clin-note-practitionerrole-ex
InstanceOf: PractitionerRole
Usage: #example
* meta.profile = "http://ns.electronichealth.net.au/fhir/cn/StructureDefinition/au-aged-care-clin-note-practitionerrole"
* identifier.type = $v2-0203#UPIN
* identifier.type.text = "Medicare Provider Number"
* identifier.system = "http://ns.electronichealth.net.au/id/medicare-provider-number"
* identifier.value = "1234561A"
* active = true
* practitioner = Reference(Practitioner/au-aged-care-clin-note-practitioner)
* organization = Reference(Organization/au-aged-care-clin-note-organization)
* telecom.system = #phone
* telecom.value = "0255507777"
* telecom.use = #work