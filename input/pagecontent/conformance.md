This page outlines the essential conformance guidelines for implementers of the Aged Care Clinical Note document. Adhering to these guidelines ensures that both sending and receiving systems meet mutual expectations, thereby enhancing interoperability. Before reading this page, implementers are advised to be familiar with [FHIR Conformance Rules](https://hl7.org/fhir/conformance-rules.html) and the FHIR standard requirements in general.

### FHIR Clinical Document
This Implementation Guide has a direct dependency on the [FHIR Clinical Documents Implementation Guide](https://build.fhir.org/ig/HL7/fhir-clinical-document/index.html). The Bundle and Composition profiles defined in this IG are derived from those defined in the FHIR Clinical Documents. Hence, all conformance rules and guidelines for FHIR Clinical Documents apply to the Aged Care Clinical Note. Implementers are expected to specifically follow the requirements defined in the [what-is-a-fhir-clinical-document](https://build.fhir.org/ig/HL7/fhir-clinical-document/index.html#what-is-a-fhir-clinical-document) section that describes the common characteristic of a clinical document. Additionally, [Human readability and rendering FHIR Clinical Documents](https://build.fhir.org/ig/HL7/fhir-clinical-document/index.html#human-readability-and-rendering-fhir-clinical-documents) section describes some necessary conformance requirements.

### AU Core and AU Base
This Implementation Guide has direct dependencies on the two key Australian FHIR Implementation Guides, [AU Base](https://build.fhir.org/ig/hl7au/au-fhir-core/index.html) and [AU Core](https://build.fhir.org/ig/hl7au/au-fhir-base/). This Implementation Guide at the current stage doesn't define any interaction and doesn't constraint the Aged Care Clinical Note to be shared and discovered in one way or another. Hence, a [Profile Support + Interaction Support](https://build.fhir.org/ig/hl7au/au-fhir-core/general-requirements.html#profile-support--interaction-support) conformance to AU Core is not required to meet the minimum requirements of conformance to the Aged Care Clinical Note. That is also to say that [Profile Only Support](https://build.fhir.org/ig/hl7au/au-fhir-core/general-requirements.html#profile-only-support) for AU Core profiles used in this IG is a requirement to meet the minimum requirements of conformance to the Aged Care Clinical Note. Those profiles are AU Core Organization, AU Core Medication, AU Core Practitioner and AU Core PractitionerRole.

### Mandatory and Must Support Elements
Mandatory elements are those with minimum cardinality > 0. Source systems of the Aged Care Clinical Note **SHALL** populate these elements to ensure conformance. If a mandatory element can't be populated by the source system, implementers are advised to follow the [Missing Data](https://build.fhir.org/ig/hl7au/au-fhir-core/general-requirements.html#missing-data) guidance from AU Core. However, in this scenario the resource remains non-conformant to the profile it derives from and how the receiving system handles the resource can't be predicted.

Throughout this Implementation Guide, some elements have been marked as Must Support. A special attention and care are to be given to Must Support elements whether they are mandatory or not. The general expectations for a non-mandatory Must Support element is that it **SHOULD** be populated by the source system if data is available while the receiving system **SHALL NOT** error whether it is populated or not. If a Must Support element is also mandatory, it follows the guidelines of the mandatory elements in the beginning of this section.

### Actors, CapabilityStatement, and Exchange Patterns
At this stage, this Implementation Guide is only concerned with the structure of an Aged Care Clinical Note. It defines a set of FHIR artefacts that when conformed with promotes the safe and consistent representation of the document without enforcing a particular approach to sharing it. Hence, this Implementation Guide doesn't define any Actors, CapabilityStatements, or interactions. This may change in the future based on feedback from the community. The sending and receiving system need to agree on a technical approach to sharing the Aged Care Clinical Note document, e.g. RESTful interaction, secure messaging, file transfer, etc...

### How to Declare Conformance
As explained above, sharing the Aged Care Clinical Note is limited to the usual interactions of a typical FHIR server. FHIR servers that choose to support the profiles defined in this Implementation Guide can declare so in their CapabilityStatement. All profiles defined in this Implementation Guide *MUST* be supported for a FHIR server to be conformant with the Aged Care Clinical Note. The profiles defined in this Implementation Guide are not designed to be shared out of the context of the Aged Care Clinical Note. This may change in the future based on feedback from the community. An instance of the AU Aged Care Clinical Note - Bundle *MAY* declare its conformance using meta.profile as highlighted below. Other resources included in the Bundle *MAY* follow a similar approach.

```
{
  "resourceType" : "Bundle",
  "id" : "ex-bundle",
  "meta" : {
    "lastUpdated" : "2025-03-17T08:39:24+10:00",
    "profile" : [
      "http://ns.electronichealth.net.au/fhir/cn/StructureDefinition/au-aged-care-clin-note-bundle"
    ]
  },
  "language" : "en-AU",
  ...
}
```