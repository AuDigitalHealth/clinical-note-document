Instance: ex-composition-anne
InstanceOf: AUAgedCareClinNoteComposition
Usage: #example
Title: "Example Composition - Aged Care Clinical Note Document Composition for patient Anne"
Description: "An example of a composition that conforms to [AU Aged Care Clinical Note Document - Composition](StructureDefinition-au-aged-care-clin-note-composition.html)."


* extension[information-recipient].extension[type].valueCodeableConcept = $v3-participation-type#PRCP "primary information recipient"
* extension[information-recipient].extension[party].valueReference = Reference(Organization/ex-organization-sunshine-acrh)

* status = #final

* type.coding = $nctis-data-components-1#100.32054

* subject = Reference(Patient/ex-patient-anne)

* date = "2025-03-17T08:39:24+10:00"

* author = Reference(PractitionerRole/ex-practitionerrole-helen-bobrester)

* title = "Progress Note for Mrs. Anne Thompson"

* custodian = Reference(Organization/ex-organization-bobrester)

* section[sectionNarrative].title = "Note Narrative"
* section[sectionNarrative].text.status = #additional
* section[sectionNarrative].text.div = "
<div xmlns=\"http://www.w3.org/1999/xhtml\">
Placeholder section text.. patient seems to have high blood pressure so I am attaching some education materials from heart foundation
</div>
"

* section[sectionNarrative].entry[attachment] = Reference(DocumentReference/ex-documentreference-blood-pressure)

* section[sectionMedications].title = "Medications"
* section[sectionMedications].text.status = #additional
* section[sectionMedications].text.div = "
<div xmlns=\"http://www.w3.org/1999/xhtml\">
During the visit Dr Mayo ordered rosuvastatin during the visit.. this is not a prescription but a record of it.
</div>
"
* section[sectionMedications].entry[medicationStatement] = Reference(MedicationStatement/ex-medicationstatement-rosuvastatin-anne)