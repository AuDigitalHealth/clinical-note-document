**Indented Usage Scenarios:**

The following are the indented usage scenarios for this profile:

- To represent the [authoring organisation](StructureDefinition-au-aged-care-clin-note-composition-definitions.html#key_Composition.author) of an Aged Care Clinical Note document
- To represent the [intended recipient - organisation](StructureDefinition-au-aged-care-clin-note-composition-definitions.html#key_Composition.extension:information-recipient.extension:party.value[x]) of an Aged Care Clinical Note document
- To represent the [organisation](StructureDefinition-au-aged-care-clin-note-practitionerrole-definitions.html#key_PractitionerRole.organization) where a certain practitioner role is available

**Key Changes to AU Core Organization Profile**

The following are the key changes made to the parent [AU Core Organization](https://build.fhir.org/ig/hl7au/au-fhir-core/StructureDefinition-au-core-organization.html) to meet the requirements of this Implementation Guide:

- The `Organization.identifier[hpio]` was made mandatory and *SHALL* be leveraged to meet the requirements of [AIHW Aged care provider—identifier, X[X\(19\)]](https://meteor.aihw.gov.au/content/774972)
- While still optional, if an address is provided it *SHALL* contain a city, `Organization.address.city`, to meet the requirements [AIHW Address components cluster](https://meteor.aihw.gov.au/content/776938)