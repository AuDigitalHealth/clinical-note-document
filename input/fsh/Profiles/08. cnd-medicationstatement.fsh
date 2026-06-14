
Profile: CND_MedicationStatement
Parent: AUCoreMedicationStatement
Id: cnd-medicationstatement
Title: "CND MedicationStatement"
Description: "This profile constrains [AU Core MedicationStatement](https://hl7.org.au/fhir/core/StructureDefinition-au-core-medicationstatement.html)to meet the requirements of this Implementation Guide for medication statements. Implementers are highly encouraged to review AU Core MedicationStatement profile before using this profile.  This profile defines a medication statement structure that localises core concepts, including terminology, for use in a Clinical Note Document context. A medication statement is a statement of current and/or past medications taken by the patient. This is not a prescription or a legally recognised medicine chart."
* ^purpose = "This profile defines medication statement requirements for a Clinical Note Document in Australia, ensuring consistent capture of current and past medication information including dosage details for inclusion in clinical notes exchanged between healthcare providers."

* medicationReference only Reference(CND_Medication)
* medicationReference MS
* subject only Reference(CND_Patient)
* basedOn MS
* reasonCode MS
* dosage MS