Profile: CND_Department
Parent: AUCoreOrganization
Id: cnd-department
Title: "CND Department"

Description: "This profile constrains [AU Core Organization](https://hl7.org.au/fhir/core/StructureDefinition-au-core-organization.html) to meet the requirements of this Implementation Guide for a healthcare organisation. Implementers are highly encouraged to review AU Core Organization profile before using this profile."

* ^purpose = "This profile defines healthcare organisation representation for a Clinical Note Document in Australia, ensuring consistent capture of organisational identifiers and address information for clinical note authoring, routing, and attribution."
* . ^short = "Clinical Note Document department or unit"

* identifier only Identifier
* identifier[hpio] 0..0
* identifier[abn] 0..0

* partOf 1..1
* partOf only Reference(CND_Organization)
