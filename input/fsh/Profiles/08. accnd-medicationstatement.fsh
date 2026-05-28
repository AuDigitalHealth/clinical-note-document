Profile: ACCND_MedicationStatement
Parent: AUBaseMedicationStatement
Id: accnd-medicationstatement
Title: "ACCND MedicationStatement"
Description: "This profile defines a medication statement structure that localises core concepts, including terminology, for use in an Aged Care Clinical Note Document context. A medication statement is a statement of current and/or past medications taken by the patient. This is not a prescription or a legally recognised medicine chart."

* . ^short = "Australian Aged Care Clinical Note DocumentMedicationStatement"

* medicationReference only Reference(ACCND_Medication)
* medicationReference MS
* subject only Reference(ACCND_Patient)
* basedOn MS
* reasonCode MS
* dosage MS