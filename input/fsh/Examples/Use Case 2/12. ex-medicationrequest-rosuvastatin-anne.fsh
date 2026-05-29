Instance: ex-medicationrequest-rosuvastatin-anne
InstanceOf: CND_MedicationRequest
Usage: #example
Title: "Example MedicationRequest - Rosuvastatin for patient Anne"
Description: "An example of a medication request that conforms to [Clinical Note Document - MedicationRequest](StructureDefinition-cnd-medicationrequest.html). This request was authored by [Dr Mayo](Practitioner-ex-practitioner-helen.html) during a visit to [Sunshine Residential Aged Care Home](Organization-ex-organization-sunshine-acrh.html)."

* status = #active
* intent = #order
* medicationReference = Reference(Medication/ex-medication-crestor)
* subject = Reference(Patient/ex-patient-anne) "Mrs. Anne Thompson"
* requester = Reference(PractitionerRole/ex-practitionerrole-helen-bobrester)
* reasonCode = $sct#414416008 "H/O: hypercholesterolaemia"
* dosageInstruction.timing.repeat.frequency = 3
* dosageInstruction.timing.repeat.period = 1
* dosageInstruction.timing.repeat.periodUnit = #wk
* dosageInstruction.timing.repeat.dayOfWeek[0] = #mon
* dosageInstruction.timing.repeat.dayOfWeek[+] = #wed
* dosageInstruction.timing.repeat.dayOfWeek[+] = #sat
* dosageInstruction.doseAndRate.doseQuantity.value = 20
* dosageInstruction.doseAndRate.doseQuantity.unit = "mg"
