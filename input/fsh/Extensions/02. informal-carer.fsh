Invariant: inv-01-carer-indicator-error
Description: "If indicator is not 'Yes', then no carers SHALL be provided."
Expression: "extension.where(url = 'indicator').value.coding.where(system = 'http://snomed.info/sct' and code = '373066001').empty() implies extension.where(url = 'carer').empty()"
Severity: #error

Invariant: inv-02-carer-indicator-warning
Description: "If indicator is 'Yes', then at least one carer SHOULD be provided."
Expression: "extension.where(url = 'indicator').value.coding.where(system = 'http://snomed.info/sct' and code = '373066001').exists() implies extension.where(url = 'carer').value.exists()"
Severity: #warning

Extension: InformalCarer
Id: informal-carer
Title: "Informal Carer"
Description: "This extension can be used to represent information about an informal carer of a patient. An informal carer includes any person, such as a family member, friend or neighbour, who is giving regular, ongoing assistance to another person. This may provide healthcare providers with additional information on the patients support system and identified contact person. The definition for the patient’s informal carer existence indicator is the same described in the [definition section](https://meteor.aihw.gov.au/content/787901) of the NMDS. Additionally, this extension allows for the representation of the carer information."
Context: Patient

* ^purpose = "This extension supports the capture of informal carer information for a patient in a Clinical Note Document context, enabling healthcare providers to record the existence and details of informal carers such as family members, friends, or neighbours who provide regular ongoing assistance, in alignment with the AIHW NMDS informal carer existence indicator definition."
* ^status = #active
* ^experimental = false

* obeys inv-01-carer-indicator-error
* obeys inv-02-carer-indicator-warning

* extension contains
    indicator 1..1 MS and
    carer 0..* MS

* extension[indicator].value[x] only CodeableConcept
* extension[indicator].value[x] from InformalCarerExistenceIndicatorValueSet (required)
* extension[indicator].value[x] ^short = "Informal carer existence indicator"
* extension[indicator].value[x] 1..1

* extension[carer].value[x] only Reference
* extension[carer].value[x] only Reference(AUBaseRelatedPerson)
* extension[carer].value[x] ^short = "Informal carer details"
* extension[carer].value[x] 1..1