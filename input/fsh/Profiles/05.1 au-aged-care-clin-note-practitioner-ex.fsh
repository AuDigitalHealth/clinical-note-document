Alias: $v2-0203 = http://terminology.hl7.org/CodeSystem/v2-0203
Alias: $v2-0203_1 = http://terminology.hl7.org.au/CodeSystem/v2-0203
Alias: $1220.0 = http://www.abs.gov.au/ausstats/abs@.nsf/mf/1220.0

Instance: au-aged-care-clin-note-practitioner-ex
InstanceOf: Practitioner
Usage: #example
* meta.profile = "http://ns.electronichealth.net.au/fhir/cn/StructureDefinition/au-aged-care-clin-note-practitioner"
* identifier[0].type = $v2-0203#NPI "National provider identifier"
* identifier[=].type.text = "HPI-I"
* identifier[=].system = "http://ns.electronichealth.net.au/id/hi/hpii/1.0"
* identifier[=].value = "8003619900015717"
* identifier[+].type = $v2-0203_1#AHPRA "Australian Health Practitioner Regulation Agency Registration Number"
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
* qualification.identifier.type = $v2-0203_1#AHPRA "Australian Health Practitioner Regulation Agency Registration Number"
* qualification.identifier.type.text = "Ahpra Registration Number"
* qualification.identifier.system = "http://hl7.org.au/id/ahpra-registration-number"
* qualification.identifier.value = "MED0000932846"
* qualification.code = $1220.0#253917 "Diagnostic and Interventional Radiologist"
* qualification.code.text = "Diagnostic radiology"
* qualification.issuer.display = "Ahpra"