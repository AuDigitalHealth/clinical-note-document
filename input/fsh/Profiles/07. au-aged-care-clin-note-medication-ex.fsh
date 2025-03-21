Instance: example-aged-care-medication
InstanceOf: AUAgedCareClinNoteMedication
Usage: #example
Title: "AU Aged Care Clinical Note - medication"
Description: "An example of Cresor 20mg tablet, 30 pack medication."

* extension[genericName].valueString = "Crestor"
* extension[brandName].valueString = "Rosuvastatin"

// * extension[0].url = "http://hl7.org.au/fhir/StructureDefinition/medication-generic-name"
// * extension[=].valueString = "Rosuvastatin"
// * extension[+].url = "http://hl7.org.au/fhir/StructureDefinition/medication-brand-name"
// * extension[=].valueString = "Crestor"
* code.text = "Cresor 20mg tablet, 30 pack"
* manufacturer.display = "A. Menarini Australia Pty Ltd"
* form.text = "Tablet"
* ingredient.itemCodeableConcept.text = "Rosuvastatin"
* ingredient.strength.numerator.value = 20
* ingredient.strength.numerator.unit = "mg"
* ingredient.strength.denominator.value = 1
* ingredient.strength.denominator.unit = "unit"