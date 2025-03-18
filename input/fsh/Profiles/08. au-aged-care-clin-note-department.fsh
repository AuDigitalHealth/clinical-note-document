Profile: AUAgedCareClinNoteDepartment
Parent: AUCoreOrganization
Id: au-aged-care-clin-note-department
Title: "AU Aged Care Clinical Note - Department"
Description: "This profile constrains [AU Core Organization](https://build.fhir.org/ig/hl7au/au-fhir-core/StructureDefinition-au-core-organization.html) to meet the requirements of this Implementation Guide for a healthcare organisation department or unit. Implementers are highly encouraged to review AU Core Organization profile before using this profile."


* ^status = #draft
* ^experimental = false

* . ^short = "A department or a unit within a healthcare organisation in Australian Aged Care Clinical Note context"

* identifier only Identifier
* identifier[hpio] 0..0
* identifier[abn] 0..0

* partOf 1..1
* partOf only Reference(AUAgedCareClinNoteOrganization)
