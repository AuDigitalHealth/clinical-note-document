Instance: ex-medicationstatement-rosuvastatin-anne
InstanceOf: AUAgedCareClinNoteMedicationStatement
Usage: #example
Title: "Example MedicationStatement - Rosuvastatin by Dr Mayo for patient Anne"
Description: "An example of medication statement that conforms to [AU Aged Care Clinical Note Document - MedicationStatement](StructureDefinition-au-aged-care-clin-note-medicationstatement.html). This statement was made by [Dr Mayo](Practitioner-ex-practitioner-helen.html) during a visit to [Sunshine Residential Aged Care Home](Organization-ex-organization-sunshine-acrh.html)."

* status = #active
* medicationReference = Reference(Medication/ex-medication-crestor)
* subject = Reference(Patient/ex-patient-anne) "Mrs. Anne Thompson"
* reasonCode = $sct#414416008 "H/O: hypercholesterolaemia"
* informationSource = Reference(Practitioner/ex-practitioner-helen)
* dosage.timing.repeat.frequency = 3
* dosage.timing.repeat.period = 1
* dosage.timing.repeat.periodUnit = #wk
* dosage.timing.repeat.dayOfWeek[0] = #mon
* dosage.timing.repeat.dayOfWeek[+] = #wed
* dosage.timing.repeat.dayOfWeek[+] = #sat