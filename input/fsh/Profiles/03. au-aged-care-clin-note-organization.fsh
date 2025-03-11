Profile: AUAgedCareClinNoteOrganization
Parent: AUCoreOrganization
Id: au-aged-care-clin-note-organization
Title: "AU Aged Care Clinical Note - Organization"
Description: "This profile constrains [AU Core Organization](https://build.fhir.org/ig/hl7au/au-fhir-core/StructureDefinition-au-core-organization.html) to meet the requirements of this Implementation Guide for a healthcare organisation. Implementers are highly encouraged to review AU Core Organization profile before using this profile."

* ^status = #draft
* ^experimental = false

* . ^short = "A healthcare organisation in Australian Aged Care Clinical Note context"

* identifier[hpio] 1..1

* address only AustralianAddress
* address.city 1..1