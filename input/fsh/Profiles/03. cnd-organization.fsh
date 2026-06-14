Invariant: inv-01-org-identifier-length
Description: "Identifier must be between 1 and 20 characters, allowing the alphabetic and numeric character sets (including special characters), and may contain blank characters."
Expression: "value.length() >= 1 and value.length() <= 20"
Severity: #error

Profile: CND_Organization
Parent: AUCoreOrganization
Id: cnd-organization
Title: "CND Organization"
Description: "This profile constrains [AU Core Organization](https://hl7.org.au/fhir/core/StructureDefinition-au-core-organization.html) to meet the requirements of this Implementation Guide for a healthcare organisation department or unit. Implementers are highly encouraged to review AU Core Organization profile before using this profile."

* ^purpose = "This profile defines healthcare department or unit representation for a Clinical Note Document in Australia, ensuring consistent capture of sub-organisational details for clinical note authoring attribution and routing within healthcare organisations. "
* . ^short = "Clinical Note Document Organization"

* identifier 1..*
* identifier obeys inv-01-org-identifier-length

* address only AustralianAddress
* address.city 1..1