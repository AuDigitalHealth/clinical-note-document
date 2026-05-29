Profile: CND_MedicationRequest
Parent: AUBaseMedicationRequest
Id: cnd-medicationrequest
Title: "CND MedicationRequest"
Description: "This profile defines a medication request structure that localises core concepts, including terminology, for use in a Clinical Note Document context."

* . ^short = "Australian Clinical Note Document MedicationRequest"

* medicationReference only Reference(CND_Medication)
* medicationReference MS
* subject only Reference(CND_Patient)
* requester MS
* reasonCode MS
* dosageInstruction MS
