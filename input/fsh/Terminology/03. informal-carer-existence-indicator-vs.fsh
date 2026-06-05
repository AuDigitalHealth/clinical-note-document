ValueSet: InformalCarerExistenceIndicatorValueSet
Id: informal-carer-existence-indicator-vs
Title: "Informal Carer Existence Indicator"
Description: "The Informal Carer Existence Indicator value set defines concepts for the existence of Informal Carer."
* ^purpose = "This value set defines the permitted codes for indicating the existence of an informal carer for a patient in a Clinical Note Document context, supporting consistent capture of informal carer presence information in alignment with the AIHW NMDS informal carer existence indicator definition."
* ^identifier.system = "urn:ietf:rfc:3986"
* ^identifier.value = "urn:oid:2.16.840.1.113883.2.3.4.2.4.1"
* ^experimental = false

* include http://snomed.info/sct#373066001 "Yes"
* include http://snomed.info/sct#373067005 "No"
* include http://terminology.hl7.org/CodeSystem/data-absent-reason#not-applicable "Not Applicable"
* include http://terminology.hl7.org/CodeSystem/data-absent-reason#unknown "Unknown"
* include http://terminology.hl7.org/CodeSystem/data-absent-reason#not-asked "not asked"