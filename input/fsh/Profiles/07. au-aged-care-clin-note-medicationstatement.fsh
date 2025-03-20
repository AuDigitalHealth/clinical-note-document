Profile: AUAgedCareClinNoteMedicationStatement
Parent: AUBaseMedicationStatement
Id: au-aged-care-clin-note-medicationstatement
Title: "AU Aged Care Clinical Note - MedicationStatement"
Description: "This profile defines a medication statement structure that localises core concepts, including terminology, for use in an Aged Care Clinical Note context."

* medicationReference only Reference(AUAgedCareClinNoteMedication)
* medicationReference MS
* subject only Reference(AUAgedCareClinNotePatient)
* basedOn MS
* reasonCode MS
* dosage MS