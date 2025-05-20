
Guidance on the use of Composition.category and Composition.type  - to follow.

### General terminology usage
The Aged Care Clinical Note is designed for systems that require reporting using AIHW Meteor codes, while the exchange medium, FHIR utilises HL7/NCTS codes. This implementation guide acknowledges AIHW Meteor codes as valid and important codes; hence a number of bi-directional concept maps have been created to facilitate the translation of the AIHW Meteor codes with the HL7/NCTS codes - refer to [Terminology Artefacts](terminology-artefacts.html).

### Concept maps
Concept maps are required to support the Aged care Clinical note document project. The Aged Care Clinical note document provides standards for the exchange of clinical document notes for the patient, between the Aged care CIS and GP systems. The information requirements reference the use of Meteor AIHW data to represent patient demographics (sex, gender, indigenous status) but the data exchange medium is FHIR. To enable the reporting of the data (any translation from Meteor codes to HL7 FHIR, back and forth) and to ensure that different systems can interact with each other (some systems might be using Meteor codes, some may be using FHIR terminology) a national bi-directional mapping framework is necessary - refer to [Terminology Artefacts](terminology-artefacts.html).