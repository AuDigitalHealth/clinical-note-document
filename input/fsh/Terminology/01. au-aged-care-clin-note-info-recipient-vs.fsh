ValueSet: InformationRecipientTypeVS
Id: information-recipient-type-vs
Title: "Information Recipient Type"
Description: "Subset of codes from v3-ParticipationType for use as Clinical Document Information Recipient codes."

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