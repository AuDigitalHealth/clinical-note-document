Profile: AUAgedCareClinNoteMedicationStatement
Parent: AUBaseMedicationStatement
Id: au-aged-care-clin-note-medicationstatement
Title: "AU Aged Care Clinical Note - MedicationStatement"
Description: "A medication statement is a statement of current and/or past medications taken by the patient. This is not a prescription or a legally recognised medicine chart."

* . ^short = "Australian Aged Care Clinical Note MedicationStatement"

* medicationReference only Reference(AUAgedCareClinNoteMedication)
* medicationReference MS
* subject only Reference(AUAgedCareClinNotePatient)
* basedOn MS
* reasonCode MS
* dosage MS