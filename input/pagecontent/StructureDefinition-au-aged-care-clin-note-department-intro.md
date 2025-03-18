**Indented Usage Scenarios:**

The following are the indented usage scenarios for this profile:

- To represent the [intended recipient - department](StructureDefinition-au-aged-care-clin-note-composition-definitions.html#key_Composition.extension:information-recipient.extension:party.value[x]) of an Aged Care Clinical Note document

**Key Changes to AU Core Organization Profile**

The following are the key changes made to the parent [AU Core Organization](https://build.fhir.org/ig/hl7au/au-fhir-core/StructureDefinition-au-core-organization.html) to meet the requirements of this Implementation Guide:

- `Organization.identifier` is still optional and can only be of type [Identifier](https://hl7.org/fhir/R4/datatypes.html#Identifier). Slices for HPIO, ABN, and other identifier types not applicable to departments or units are not allowed.
- `Organization.partOf` was made mandatory and *SHALL* reference an [AU Aged Care Clinical Note - Organization](StructureDefinition-au-aged-care-clin-note-organization.html)