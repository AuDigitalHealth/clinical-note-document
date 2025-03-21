Instance: example-aged-care-medicationstatement
InstanceOf: AUAgedCareClinNoteMedicationStatement
Usage: #example
Title: "AU Aged Care Clinical Note - medication statement"
Description: "An example of medication statement."

* status = #active
* medicationReference = Reference(Medication/example-aged-care-medication)
* subject = Reference(Patient/au-aged-care-clin-note-patient-ex) "Mrs. Anne Thompson"
* reasonCode = $sct#10572007 "13q partial trisomy syndrome"
* informationSource = Reference(PractitionerRole/au-aged-care-clin-note-practitionerrole-ex)
* dosage.timing.repeat.frequency = 3
* dosage.timing.repeat.period = 1
* dosage.timing.repeat.periodUnit = #wk
* dosage.timing.repeat.dayOfWeek[0] = #mon
* dosage.timing.repeat.dayOfWeek[+] = #wed
* dosage.timing.repeat.dayOfWeek[+] = #sat