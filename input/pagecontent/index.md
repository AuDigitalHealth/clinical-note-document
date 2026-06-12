# Clinical Note Document FHIR Implementation Guide


### Introduction

This guide is a collection of HL7® FHIR® Release 4 (R4) artefacts authored and maintained by the Australian Digital Health Agency.

The goal of the Clinical Note Document is to provide a consistent method for passing clinical information relevant to a clinical care setting from one healthcare organisation to another in a safe and secure manner using existing point-to-point transfer mechanisms. It aims at addressing an identified gap in how healthcare organisations transfer health information between clinical information systems (CIS) where a standard format does not exist.

This Implementation Guide outlines scenarios where the Clinical Note Document is beneficial and recommends a structured format using FHIR artefacts. At this stage, it doesn't provide any guidance on how the Clinical Note Document may be exchanged. It assumes that already established exchange mechanisms will continue to be used in the first instance.

The Clinical Note Document FHIR Implementation Guide is an open specification, allowing implementers to extend it for their own use cases as long as they meet its conformance requirements.

### Overview
The development of the Clinical Note Document has emerged from the aged care clinical information systems requirements workstream (ACCIS), which responded to recommendations 68 and 109 of the [Royal Commission into Quality and Safety](https://www.royalcommission.gov.au/aged-care). 
The development of the ACCIS requirements identified a gap in how healthcare organisations transfer clinical information to and from a clinical information system (CIS) to another clinical software system where a standard format does not already exist. 

The development of the Clinical Note Document supports and aligns with interoperability as a strategic priority in the [Australian National Digital Health Strategy](https://www.digitalhealth.gov.au/national-digital-health-strategy), as outlined in the National Healthcare Interoperability Plan 2023-2028, which states that interoperability of clinical information is essential to high-quality, sustainable health care in which clinical information is collected in a prescribed manner and can be shared in real time with patients and their providers. 

Specifically, Action 3.5 in Priority Area 3 – Information Sharing is to assess the current interoperability between GP and residential care and primary care systems, identifying issues, requirements and potential solutions to resolve issues. 

The Clinical Note Document also aligns with Outcome 3 of the [Aged Care Data and Digital Strategy 2024-2029](https://www.health.gov.au/resources/publications/aged-care-data-and-digital-strategy-2024-2029): Data is shared and reused securely to deliver a sustainable and continually improving care delivery system. Best efforts were made to align the Clinical Note Document to the National Minimum Data Set v1.

Standards create consistency and compatibility, support a single source of truth, and enable interoperability. This document describes the scenarios and business requirements for the Clinical Note Document, leveraging existing standards and infrastructure. 

Efforts to standardise software systems aligns to the interoperability principles stated in the [National Healthcare Interoperability Plan (Agency2023)](https://www.digitalhealth.gov.au/about-us/strategies-and-plans/national-healthcare-interoperability-plan). The sections in this document specifically aligns to the following interoperability principles: 
-	health information is discoverable and accessible 
-	national healthcare identifiers are used across the healthcare sector 
-	national digital health standards and specifications are agreed and adopted 
-	core national healthcare digital infrastructure is used across the sector 
-	collaboration and stakeholder engagement underpin interoperability.

The standardising of software systems needs to reflect the above interoperability principles.


### How to read this guide

This guide is divided into several pages which are listed at the top of each page in the menu bar.

- [Home](index.html): This page provides the introduction and scope for the Implementation Guide.
- [Conformance](conformance.html): This page describes the set of rules to claim conformance to this guide including the expectations for *Mandatory* and *Must Support* elements.
- [Guidance](guidance.html): These pages provide additional guidance on some topics to ensure a clearer pathway for consistent implementation by adopting organisations. These topics are:
  - [Terminology](terminology-guidance.html): This page provide guidance on some key terminology concepts that are key for interoperability.
  - [Author and Recipient](author-and-recipient.html): This page provides guidance on how to represent authoring and receiving parties of the Clinical Note Document.
  - [Use Cases](use-cases.html): This page highlights some potential use cases for the Clinical Note Document.
- [Security and Privacy](security-and-privacy.html): This page provides Security requirements including TLS encryption standards, FHIR communications security, and privacy obligations for Health Connect Provider Directory implementations.
- [FHIR Artefacts](artifacts.html): These pages provide detailed descriptions and formal definitions for all the FHIR artefacts defined in this guide.
  - [Profiles and Extensions](profiles-and-extensions.html): This page lists the FHIR profiles and extensions that are defined in this guide.
  - [Terminology Artefacts](terminology-artefacts.html): This page lists the FHIR terminology that are defined in this guide.
- [Examples](examples.html): This page lists all the examples used in this Implementation Guide.
- [Support](downloads.html): This section provides support resources for implementers.
  - [Known Issues](known-issues.html): This page lists known issues with this specification at the time of publishing along with their descriptions.
  - [Downloads](downloads.html): This page provides links to downloadable artefacts including the Agency FHIR NPM package.
- [Change Log](changelog.html): This page documents the version history and changes made to this implementation guide across different releases.
- [Licence and Legal](legal.html): This page lists the licensing, copyright, and disclaimers under which this guide is issued.

### Document purpose and scope

The primary aim of this implementation guide is to support implementers adopting the Clinical Note Document (CND) using [FHIR, Release 4 (v{{ site.data.fhir.version }}) [HL7FHIR4]](#HL7FHIR4). It provides the technical specifications, FHIR profiles, extensions, and terminology definitions required to create and consume interoperable Clinical Note Documents across healthcare organisations.

This document describes specific conformance expectations such as profile obligations, cardinality and terminology constraints, validation requirements, and implementation guidance needed for consistent CND exchange. Other requirements, such as local workflow design, user interface behaviour, and organisation-specific operational processes, are managed separately and remain the responsibility of implementing systems.

Reference has been made to International and Australian Standards, and to Standards from HL7. The following standards are referred to in the text in such a way that some or all of its content constitutes requirements for the purposes of this specification:
* [FHIR, Release 4 (v{{ site.data.fhir.version }}) [HL7FHIR4]](#HL7FHIR4)
* [Australian Base Profiles Implementation Guide [HL7AUBIG]](#HL7AUBIG)
* [Australian Core Profiles Implementation Guide [HL7AUCIG]](#HL7AUCIG)
* [FHIRPath Specification v2.0.0 [HL7FHIRPATH]](#HL7FHIRPATH)
* [FHIR Clinical Documents v1.0.1 [HL7FHIRCDIG]](#HL7FHIRCDIG)

Wherever possible, material in this specification is based on existing standards. All efforts have been made to minimise divergence from the HL7 Australia standards ([AU Core [HL7AUCIG]](#HL7AUCIG) and [AU Base [HL7AUBIG]](#HL7AUBIG)) to provide for system interoperability and compatibility with other profiles. Issues of an editorial nature in the source material (such as spelling or punctuation errors) are intentionally reproduced.

### Intended audience

This implementation guide is aimed at software development teams, architects, and designers that integrate with the Health Connect Provider Directory system.

This implementation guide and related artefacts are technical in nature and the audience is expected to be familiar with the language of health data specifications and to have some familiarity with health information standards and specifications, such as FHIR.

### Relationships with other work

This implementation guide builds on other specifications, helping ensure a consistent approach to data sharing that should ease adoption. The specific guides used, and the portions relevant from each of them are as follows:

{% include dependency-table-short.xhtml %}

### Cross version analysis

{% include cross-version-analysis.xhtml %}

### Global profiles

{% include globals-table.xhtml %}

### References

|[<a name="HL7AUBIG">HL7AUBIG</a>]| HL7 Australia, FHIR R4 standard for AU Base Implementation Guide, v6.0.0|
||[https://hl7.org.au/fhir/6.0.0/index.html](https://hl7.org.au/fhir/6.0.0/index.html)|  

|[<a name="HL7FHIR4">HL7FHIR4</a>]|Health Level Seven, Inc., 30 October 2019, FHIR R4.|
||[http://hl7.org/fhir/R4/](http://hl7.org/fhir/R4/)|

|[<a name="HL7AUCIG">HL7AUCIG</a>]| HL7 Australia, FHIR R4 standard for AU Core Implementation Guide, v2.0.0|
||[https://hl7.org.au/fhir/core/2.0.0/index.html](https://hl7.org.au/fhir/core/2.0.0/index.html)|  

|[<a name="HL7FHIRPATH">HL7FHIRPATH</a>]| HL7 International, FHIRPath Specification, v2.0.0|
||[http://hl7.org/fhirpath](http://hl7.org/fhirpath)|

|[<a name="HL7FHIRCDIG">HL7FHIRCDIG</a>]|Health Level Seven, Inc., 30 January 2026, v.1.0.1|
||[https://hl7.org/fhir/uv/fhir-clinical-document/en/](https://hl7.org/fhir/uv/fhir-clinical-document/en/)|