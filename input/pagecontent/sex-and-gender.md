### Individual Gender Identity
The Clinical Note document incorporates the [Individual Gender Identity](http://hl7.org/fhir/StructureDefinition/individual-genderIdentity) extension to facilitate the exchange of Patient's gender data within [Cinical Note Patient](StructureDefinition-au-aged-care-clin-note-patient.html), (as outlined in the [HL7 Gender Harmony IG](https://hl7.org/xprod/ig/uv/gender-harmony/informative1/)). The [Individual Gender Identity](http://hl7.org/fhir/StructureDefinition/individual-genderIdentity) extension is intended for use in [Cinical Note Patient](StructureDefinition-au-aged-care-clin-note-patient.html). The Clinical Note directly adopts the implementation guidance provided in the [Gender Identity](https://build.fhir.org/ig/hl7au/au-fhir-base/sexgender.html#gender-identity-gi) section of the AU Base [Sex and Gender](https://build.fhir.org/ig/hl7au/au-fhir-base/sexgender.html) documentation without any modifications.

### Person Recorded Sex Or Gender
The Clinical Note document incorporates the Recorded Sex or Gender extension to facilitate the exchange of a Patient's sex data within [Cinical Note Patient](StructureDefinition-au-aged-care-clin-note-patient.html), (as outlined in the [HL7 Gender Harmony IG](https://hl7.org/xprod/ig/uv/gender-harmony/informative1/)). The [Person Recorded Sex or Gender extension](http://hl7.org/fhir/StructureDefinition/individual-recordedSexOrGender) is designated for use in [Cinical Note Patient](StructureDefinition-au-aged-care-clin-note-patient.html). The Clinical Note directly adopts the implementation guidance provided in the [Gender Identity](https://build.fhir.org/ig/hl7au/au-fhir-base/sexgender.html#recorded-sex-or-gender) section of the AU Base [Sex and Gender](https://build.fhir.org/ig/hl7au/au-fhir-base/sexgender.html) documentation without any modifications.

### Administrative Gender (Patient.gender)
The Clinical Note document facilitates the exchange of a Patient's sex and gender data through [Person Recorded Sex Or Gender](http://hl7.org/fhir/StructureDefinition/individual-recordedSexOrGender) and [Individual Gender Identity](http://hl7.org/fhir/StructureDefinition/individual-genderIdentity) rather than relying on Administrative Gender, represented in the element Patient.gender as the primary gender property.

### Deriving Clinical Note Patient from AU Base Patient
To enable the exchange of Patient's gender and sex data, it was appropriate to derive [Cinical Note Patient](StructureDefinition-au-aged-care-clin-note-patient.html) from [AU Base Patient](http://hl7.org.au/fhir/StructureDefinition/au-patient) instead of [AU Core Patient](http://hl7.org.au/fhir/core/StructureDefinition/au-core-patient) as the latter enforces the mandatory inclusion of the Patient.gender data element and imposes a support obligation for it.




