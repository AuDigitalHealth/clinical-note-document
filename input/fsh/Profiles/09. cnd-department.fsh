Profile: CND_Department
Parent: AUCoreOrganization
Id: cnd-department
Title: "CND Department"

Description: "This profile constrains [AU Core Organization](https://build.fhir.org/ig/hl7au/au-fhir-core/StructureDefinition-au-core-organization.html) to meet the requirements of this Implementation Guide for a healthcare organisation department or unit. Implementers are highly encouraged to review AU Core Organization profile before using this profile."

* ^purpose = "This profile defines healthcare department or unit representation for a Clinical Note Document in Australia, ensuring consistent capture of sub-organisational details for clinical note authoring attribution and routing within healthcare organisations."
* . ^short = "Clinical Note Document department or unit"

* identifier only Identifier
* identifier[hpio] 0..0
* identifier[abn] 0..0

* partOf 1..1
* partOf only Reference(CND_Organization)
