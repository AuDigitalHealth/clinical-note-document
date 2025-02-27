Profile: AuComposition
Parent: ClinicalDocumentComposition
Id: aU-composition
Title: "Australian Composition"
Description: "Base Composition for MHR clinical documents"


* id ^definition = "Unique id for the element within a resource (for internal references). This may be any string value that does not contain spaces"
* id ^short = "Unique id for inter-element referencing"
* subject only Reference(AUCorePatient)
* author only Reference(AUCorePractitioner or AUCorePractitionerRole or AUCorePatient)
* custodian only Reference(AUCoreOrganization)
* extension[consent] 1..*

* extension ^slicing.discriminator.type = #value
* extension ^slicing.discriminator.path = "url"
* extension ^slicing.rules = #open
* extension ^slicing.description = "Some text slice"
* extension ^slicing.ordered = false

* extension contains ExampleExtension named exampleExtension 0..1 MS
* extension contains slice2
* extension contains slice3


* identifier.extension ^slicing.discriminator.type = #value
* identifier.extension ^slicing.discriminator.path = ""
* identifier.extension ^slicing.rules = #open
* identifier.extension ^slicing.description = ""
* identifier.extension ^slicing.ordered = false
