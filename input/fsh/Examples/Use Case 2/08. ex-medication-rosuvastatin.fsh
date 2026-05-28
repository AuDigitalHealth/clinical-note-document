Instance: ex-medication-crestor
InstanceOf: CND_Medication
Usage: #example
Title: "Example Medication - Rosuvastatin Medication"
Description: "An example of a medication that conforms to [Clinical Note Document - Medication](StructureDefinition-cnd-medication.html) profile. "

* extension[genericName].valueString = "Rosuvastatin"
* extension[brandName].valueString = "Crestor"

* code.text = "Crestor 20mg tablet, 30 pack"
* manufacturer.display = "A. Menarini Australia Pty Ltd"
* form.text = "Tablet"
* ingredient.itemCodeableConcept.text = "Rosuvastatin"
* ingredient.strength.numerator.value = 20
* ingredient.strength.numerator.unit = "mg"
* ingredient.strength.denominator.value = 1
* ingredient.strength.denominator.unit = "unit"