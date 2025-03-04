Alias: $au-informal-carer-existence-indicator = http://ns.electronichealth.net.au/fhir/cn/ValueSet/au-informal-carer-existence-indicator-vs

Extension: AUInformalCarerExistenceIndicator
Id: au-informal-carer-existence-indicator
Title: "Informal Carer Existence Indicator"
Description: "This extension applies to the Patient where a informal carer is present. 	
Informal carers may include those people who receive a pension or benefit for their caring role and people providing care under family care agreements. Excluded from the definition of informal carers are volunteers organised by formal services and paid workers. "
Context: Patient
* ^status = #draft
* ^experimental = false
* ^url = "http://ns.electronichealth.net.au/fhir/cn/StructureDefinition/au-informal-carer-existence-indicator"
* . ..1
* . ^short = "Patient's informal carer existence indicator"
* url = "http://ns.electronichealth.net.au/fhir/cn/StructureDefinition/au-informal-carer-existence-indicator" (exactly)
* value[x] 1..
* value[x] only Coding
* value[x] from $au-informal-carer-existence-indicator (required)
* value[x] ^short = "Informal Carer Existence Indicator coding"
* value[x] ^definition = "Coding of the Informal Carer Existence."
* value[x] ^binding.description = "Informal carer existence coding"