Profile: AUClinicalNoteDocumentMedicationRequest
Parent: AUBaseMedicationRequest
Id: au-clinical-note-document-medicationrequest
Title: "AU Clinical Note Document - MedicationRequest"
Description: "This profile defines a medication request structure that localises core concepts, including terminology, for use in a Clinical Note Document context."

* . ^short = "Australian Clinical Note Document MedicationRequest"

* medicationReference only Reference(AUClinicalNoteDocumentMedication)
* medicationReference MS
* subject only Reference(AUClinicalNoteDocumentPatient)
* requester MS
* reasonCode MS
* dosageInstruction MS
