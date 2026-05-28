Profile: AUClinicalNoteDocumentMedicationStatement
Parent: AUBaseMedicationStatement
Id: au-clinical-note-document-medicationstatement
Title: "AU Clinical Note Document - MedicationStatement"
Description: "This profile defines a medication statement structure that localises core concepts, including terminology, for use in a Clinical Note Document context. A medication statement is a statement of current and/or past medications taken by the patient. This is not a prescription or a legally recognised medicine chart."

* . ^short = "Australian Clinical Note DocumentMedicationStatement"

* medicationReference only Reference(AUClinicalNoteDocumentMedication)
* medicationReference MS
* subject only Reference(AUClinicalNoteDocumentPatient)
* basedOn MS
* reasonCode MS
* dosage MS