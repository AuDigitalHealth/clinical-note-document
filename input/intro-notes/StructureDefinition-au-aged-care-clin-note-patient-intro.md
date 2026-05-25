### Usage scenarios

The following are supported usage scenarios for this profile:

- Query for records associated with a patient
- Record or update a record associated with a patient
- Query for basic demographics and other administrative information about a patient
- Record or update basic demographics and other administrative information about a patient
- Read information about a patient referenced by another resource

### Profile specific implementation guidance
- An individual's IHI **SHOULD** be used in `Patient.identifier` if available, in preference to Medicare or DVA numbers.
- See guidance on the construction of identifiers in each Identifier profile and the section on [Business Identifiers](https://build.fhir.org/ig/hl7au/au-fhir-base/generalguidance.html#business-identifiers) in AU Base.
- This profile supports the sex, gender, and related concepts of: Gender Identity
  - The Clinical Note document follows the HL7 AU Base guidance for [Administrative Gender (Patient.gender)](https://build.fhir.org/ig/hl7au/au-fhir-base/sexgender.html#administrative-gender-patientgender)".
  - The Clinical Note Document patient incorporates the [Individual Gender Identity](http://hl7.org/fhir/StructureDefinition/individual-genderIdentity) extension to facilitate the exchange of Patient's gender data (as outlined in the [HL7 Gender Harmony IG](https://hl7.org/xprod/ig/uv/gender-harmony/informative1/)).
- Patient names shall be provided in parts such as `name.family` and `name.given`
  - Aged Care Clinical Note Document Preferred Name extension can be used to specify preferred name of the patient

