Profile: AUClinicalNoteDocumentDepartment
Parent: AUCoreOrganization
Id: au-clinical-note-document-department
Title: "AU Clinical Note Document - Department"
Description: "This profile constrains [AU Core Organization](https://build.fhir.org/ig/hl7au/au-fhir-core/StructureDefinition-au-core-organization.html) to meet the requirements of this Implementation Guide for a healthcare organisation department or unit. Implementers are highly encouraged to review AU Core Organization profile before using this profile."

* . ^short = "Australian Clinical Note Document department or unit"

* identifier only Identifier
* identifier[hpio] 0..0
* identifier[abn] 0..0

* partOf 1..1
* partOf only Reference(AUClinicalNoteDocumentOrganization)
