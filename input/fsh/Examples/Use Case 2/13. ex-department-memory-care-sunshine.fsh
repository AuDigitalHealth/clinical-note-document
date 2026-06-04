Instance: ex-department-memory-care-sunshine
InstanceOf: CND_Department
Usage: #example
Title: "Memory Care Unit - Sunshine Residential Home"
Description: "An example of a department, Memory Care Unit at Sunshine Residential Home, that conforms to [Clinical Note Document - Department](StructureDefinition-cnd-department.html) profile. The Memory Care Unit is a specialised dementia care unit within [Sunshine Residential Home](Organization-ex-organization-sunshine-rh.html)."

* identifier.system = "http://ns.electronichealth.net.au/id/hi/hpio/1.0"
* identifier.value = "8003626566706976"

* identifier.system = "http://terminology.hl7.org/CodeSystem/v2-0203"
* identifier.value = "81129842694"

* type = $sct#309951009 "Geriatric assessment unit"
* type.text = "Memory Care Unit"

* name = "Memory Care Unit"

* partOf = Reference(Organization/ex-organization-sunshine-rh)
