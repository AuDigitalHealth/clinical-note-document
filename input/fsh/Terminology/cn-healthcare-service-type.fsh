Alias: $service-type-1 = https://healthterminologies.gov.au/fhir/ValueSet/service-type-1

ValueSet: CNHealthcareServiceType
Id: cn-healthcare-service-type
Title: "CN Healthcare Service Type"
Description: "The CN Healthcare Service Type value set defines concepts for the type of service that the healthcare service provides"
* ^meta.profile = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^status = #active
* ^experimental = false
* ^publisher = "Australian Digital Health Agency"
* ^contact.telecom.system = #email
* ^contact.telecom.value = "help@digitalhealth.gov.au"
* ^copyright = "Copyright © 2024 Australian Digital Health Agency - All rights reserved. This content is licensed under a Creative Commons Attribution 4.0 International License. See https://creativecommons.org/licenses/by/4.0/."
* include codes from system $service-type-1
* exclude SNOMED_CT#1239131000168107 "Community services"
* exclude SNOMED_CT#224891009 "Healthcare services"
* exclude SNOMED_CT#310134006 "Social services"
* exclude SNOMED_CT#1575191000168103 "Translating and interpreting service"
* exclude SNOMED_CT#1239141000168103 "Transport service"
* exclude SNOMED_CT#413331009 "Voluntary services"