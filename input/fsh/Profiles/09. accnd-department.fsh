Profile: ACCND_Department
Parent: AUCoreOrganization
Id: accnd-department
Title: "ACCND Department"
Description: "This profile constrains [AU Core Organization](https://build.fhir.org/ig/hl7au/au-fhir-core/StructureDefinition-au-core-organization.html) to meet the requirements of this Implementation Guide for a healthcare organisation department or unit. Implementers are highly encouraged to review AU Core Organization profile before using this profile."

* . ^short = "Australian Aged Care Clinical Note Document department or unit"

* identifier only Identifier
* identifier[hpio] 0..0
* identifier[abn] 0..0

* partOf 1..1
* partOf only Reference(ACCND_Organization)
