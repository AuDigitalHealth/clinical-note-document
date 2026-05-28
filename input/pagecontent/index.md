# Aged Care Clinical Note Document FHIR Implementation Guide

{% include draft-ig-boilerplate.md %}

### Introduction

This guide is a collection of HL7® FHIR® Release 4 (R4) artefacts authored and maintained by the Australian Digital Health Agency.

The goal of the Aged Care Clinical Note document is to provide a consistent method for passing clinical information relevant to an aged care setting from one healthcare organisation to another in a safe and secure manner using existing point-to-point transfer mechanisms. It aims at addressing an identified gap in how healthcare organisations transfer health information between aged care clinical information systems (CIS) where a standard format does not exist.

This Implementation Guide outlines scenarios where the Aged Care Clinical Note document is beneficial and recommends a structured format using FHIR artefacts. At this stage, it doesn't provide any guidance on how the Aged Care Clinical Note document may be exchanged. It assumes that already established exchange mechanisms will continue to be used in the first instance.

### Overview
The development of the clinical note document has emerged from the Aged Care Clinical Information Systems (ACCIS) Requirements, which responded to recommendations 68 and 109 of the [Royal Commission into Aged Care Quality and Safety](https://www.royalcommission.gov.au/aged-care). 
The development of the ACCIS requirements identified a gap in how healthcare organisations transfer clinical information to and from an aged care clinical information system (CIS) to another clinical software system where a standard format does not already exist. 

The development of the clinical note document supports and aligns with interoperability as a strategic priority in the [Australian National Digital Health Strategy](https://www.digitalhealth.gov.au/national-digital-health-strategy), as outlined in the National Healthcare Interoperability Plan 2023-2028, which states that interoperability of clinical information is essential to high-quality, sustainable health care in which clinical information is collected in a prescribed manner and can be shared in real time with patients and their providers. 

Specifically, Action 3.5 in Priority Area 3 – Information Sharing is to assess the current interoperability between GP and residential aged care facility systems, identifying issues, requirements and potential solutions to resolve issues. 

The clinical note document also aligns with Outcome 3 of the [Aged Care Data and Digital Strategy 2024-2029](https://www.health.gov.au/resources/publications/aged-care-data-and-digital-strategy-2024-2029): Data is shared and reused securely to deliver a sustainable and continually improving aged care system. Best efforts were made to align the Clinical Note document to the National Minimum Data Set v1.

Standards create consistency and compatibility, support a single source of truth, and enable interoperability. This document describes the scenarios and business requirements for the clinical note document, leveraging existing standards and infrastructure. 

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
  - [Author and Recipient](author-and-recipient.html): This page provides guidance on how to represent authoring and receiving parties of the Aged Care Clinical Note document.
  - [Use Cases](use-cases.html): This page highlights some potential use cases for the Aged Care Clinical Note document.
- [Security and Privacy](security-and-privacy.html): This page provides Security requirements including TLS encryption standards, FHIR communications security, and privacy obligations for Health Connect Provider Directory implementations.
- [FHIR Artefacts](artifacts.html): These pages provide detailed descriptions and formal definitions for all the FHIR artefacts defined in this guide.
  - [Profiles and Extensions](profiles-and-extensions.html): This page lists the FHIR profiles and extensions that are defined in this guide.
  - [Terminology Artefacts](terminology-artefacts.html): This page lists the FHIR terminology that are defined in this guide.
- [Examples](examples.html): This page lists all the examples used in this Implementation Guide.
- [Support](downloads.html): This section provides support resources for implementers.
  - [Downloads](downloads.html): This page provides links to downloadable artefacts including the Agency FHIR NPM package.
- [Change Log](changelog.html): This page documents the version history and changes made to this implementation guide across different releases.
- [Licence and Legal](legal.html): This page lists the licensing, copyright, and disclaimers under which this guide is issued.

### Relationships with other work

This implementation guide builds on other specifications, helping ensure a consistent approach to data sharing that should ease adoption. The specific guides used, and the portions relevant from each of them are as follows:

{% include dependency-table-short.xhtml %}

### Cross version analysis

{% include cross-version-analysis.xhtml %}

### Global profiles

{% include globals-table.xhtml %}