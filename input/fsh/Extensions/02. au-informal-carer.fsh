Invariant: carer-indicator-error
Description: "If indicator is not 'Yes', then no carers SHALL be provided."
Expression: "extension.where(url = 'indicator').value.coding.where(system = 'http://ns.electronichealth.net.au/fhir/cn/CodeSystem/au-informal-carer-existence-indicator-cs').code != '1' implies extension.where(url = 'carer').empty()"
Severity: #error

Invariant: carer-indicator-warning
Description: "If indicator is 'Yes', then at least one carer SHOULD be provided."
Expression: "extension.where(url = 'indicator').value.coding.where(system = 'http://ns.electronichealth.net.au/fhir/cn/CodeSystem/au-informal-carer-existence-indicator-cs').code = '1' implies extension.where(url = 'carer').value.exists()"
Severity: #warning

Extension: AUInformalCarer
Id: au-informal-carer
Title: "Informal Carer"
Description: "This extension can be used to represent information about an informal carer of an Aged Care Patient. An informal carer includes any person, such as a family member, friend or neighbour, who is giving regular, ongoing assistance to another person. This may provide healthcare providers with additional information on the patients support system and identified contact person. The definition for the patient’s informal carer existence indicator is the same described in the [definition section](https://meteor.aihw.gov.au/content/787901) of the NMDS. Additionally, this extension allows for the representation of the carer information."
Context: Patient

* ^status = #draft
* ^experimental = false

* obeys carer-indicator-error
* obeys carer-indicator-warning

* extension contains
    indicator 1..1 MS and
    carer 0..* MS

* extension[indicator].value[x] only CodeableConcept
* extension[indicator].value[x] from AUInformalCarerExistenceIndicatorValueSet (required)
* extension[indicator].value[x] ^short = "Informal carer existence indicator"
* extension[indicator].value[x] 1..1

* extension[carer].value[x] only Reference
* extension[carer].value[x] only Reference(AUBaseRelatedPerson)
* extension[carer].value[x] ^short = "Informal carer details"
* extension[carer].value[x] 1..1