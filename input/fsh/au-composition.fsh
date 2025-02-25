Profile: au-composition
Parent: ClinicalDocumentComposition
Id: AU-composition
Title: "Australian Composition"
Description: "Base Composition for MHR clinical documents"
* id ^definitions = "Unique id for the element within a resource (for internal references). This may be any string value that does not contain spaces"
* id ^short = "Unique id for inter-element referencing"
* subject only Reference(AUCorePatient)
* author only Reference(AUCorePractitioner or AUCorePractitionerRole or AUCorePatient)
* custodian only Reference(AUCoreOrganization)
