Profile: CNPatient
Parent: AUCorePatient
Id: cn-patient
Title: "CN Patient"
Description: "The purpose of this profile is to provide a representation of a patient for exchange in Australia. This profile is derived from the [AU Core Patient](https://build.fhir.org/ig/hl7au/au-fhir-core/StructureDefinition-au-core-patient.html) profile and describes the data structures and obligations to be met when conforming to this profile."
* ^experimental = false
* ^publisher = "Australian Digital Health Agency"
* ^contact.telecom.system = #email
* ^contact.telecom.value = "help@digitalhealth.gov.au"
* ^copyright = "Copyright © 2022 Australian Digital Health Agency - All rights reserved. This content is licensed under a Creative Commons Attribution 4.0 International License. See https://creativecommons.org/licenses/by/4.0/."
* obeys inv-cn-pat-01
* extension[dateOfArrival] ^sliceName = "dateOfArrival"
* extension[dateOfArrival] ^short = "Year of Arrival"
* generalPractitioner only Reference(CNOrganisation or CNPractitionerRole)
* generalPractitioner ^condition = "inv-dh-pat-03"

Invariant: inv-cn-pat-01
Description: "If present, a general practitioner shall at least have a reference, an identifier or a display"
* severity = #error
* expression = "generalPractitioner.exists() implies generalPractitioner.all($this.reference.exists() or $this.identifier.exists() or $this.display.exists())"
* xpath = "not(exists(f:generalPractitioner)) or exists(f:generalPractitioner/f:reference) or exists(f:generalPractitioner/f:identifier) or exists(f:generalPractitioner/f:display)"