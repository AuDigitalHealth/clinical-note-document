ValueSet: InformationRecipientTypeVS
Id: information-recipient-type-vs
Title: "Information Recipient Type"
Description: "Subset of codes from v3-ParticipationType for use as Clinical Document Information Recipient codes."

* ^purpose = "This value set defines the permitted codes for identifying information recipients in a Clinical Note Document, ensuring consistent representation of primary, secondary, and tracking recipient roles for clinical note routing and attribution in aged care and related healthcare settings."
* ^experimental = false

* $v3-participation-type#IRCP "information recipient"
* $v3-participation-type#IRCP ^designation.language = #en-AU
* $v3-participation-type#IRCP ^designation.value = "information recipient"

* $v3-participation-type#PRCP "primary information recipient"
* $v3-participation-type#PRCP ^designation.language = #en-AU
* $v3-participation-type#PRCP ^designation.value = "primary information recipient"


* $v3-participation-type#TRC "tracker"
* $v3-participation-type#TRC ^designation.language = #en-AU
* $v3-participation-type#TRC ^designation.value = "tracker"