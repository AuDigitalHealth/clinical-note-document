Instance: example-aged-care-practitioner
InstanceOf: AUAgedCareClinNotePractitioner
Usage: #example
Title: "AU Aged Care Clinical Note - Dr Helen Mayo"
Description: "An example of practitioner Helen Mayo at Down under hospital"
//* identifier[hpii].type = $v2-0203#NPI "National provider identifier"
//* identifier[=].type.text = "HPI-I"
//* identifier[=].system = "http://ns.electronichealth.net.au/id/hi/hpii/1.0"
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