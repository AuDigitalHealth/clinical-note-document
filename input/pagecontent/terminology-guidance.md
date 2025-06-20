
Guidance on the use of Composition.category and Composition.type  - to follow.

### General terminology usage
The Aged Care Clinical Note is designed for systems that require reporting using AIHW Meteor codes, while the exchange medium, FHIR utilises HL7/NCTS codes. This implementation guide acknowledges AIHW Meteor codes as valid and important codes; hence a number of bi-directional concept maps have been created to facilitate the translation of the AIHW Meteor codes with the HL7/NCTS codes.

#### Value sets relevant to this Implementation Guide
- [Australian Indigenous Status](https://healthterminologies.gov.au/fhir/ValueSet/australian-indigenous-status-1)
- Person Sex  (based on METEOR 741686|Person—sex, code X) - url to follow
- Person Gender (based on [METEOR 741842|Person—gender, code X]) - url to follow


#### Code systems relevant to this Implementation Guide
- [Australian Indigenous Status](https://healthterminologies.gov.au/fhir/CodeSystem/australian-indigenous-status-1)
- Person Sex  (based on METEOR 741686|Person—sex, code X) - url to follow
- Person Gender (based on [METEOR 741842|Person—gender, code X]) - url to follow

### Concept maps
Concept maps are required to support the Aged care Clinical note document project. The Aged Care Clinical note document provides standards for the exchange of clinical document notes for the patient, between the Aged care CIS and GP systems. The information requirements reference the use of Meteor AIHW data to represent patient demographics (sex, gender, indigenous status) but the data exchange medium is FHIR. To enable the reporting of the data (any translation from Meteor codes to HL7 FHIR, back and forth) and to ensure that different systems can interact with each other (some systems might be using Meteor codes, some may be using FHIR terminology) a national bi-directional mapping framework is necessary.


#### Concept Maps relevant to this Implementation Guide
- METEOR Person Sex 635126 to Person Sex  - url to follow
- METEOR Person Sex 741686 to Person Sex  - url to follow
- METEOR Person Gender 635994 to Person Gender  - url to follow
- Person Sex to HL7 FHIR Administrative Gender  - url to follow
- HL7 FHIR Administrative Gender to Person Sex  - url to follow
- Person Gender to HL7 FHIR Gender Identity  - url to follow
- HL7 FHIR Gender Identity to Person Gender  - url to follow
- Person Sex to HL7 FHIR Sex Parameter for Clinical Use  - url to follow
- HL7 FHIR Sex Parameter for Clinical Use to Person Sex  - url to follow
