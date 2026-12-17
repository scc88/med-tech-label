// =====================================================================
// Extensions: labeling information with no direct home in FHIR R5
// =====================================================================

Extension: AuthorisedRepresentative
Id: authorised-representative
Title: "Authorised Representative"
Description: "The authorised representative (for example the EU authorised representative under MDR Art. 11) named on the label of a device whose manufacturer is established outside the jurisdiction. Information element L18."
* ^status = #draft
* ^experimental = true
* ^context[0].type = #element
* ^context[0].expression = "DeviceDefinition"
* value[x] only Reference(OrganizationELabel)
* valueReference 1..1

Extension: ImplantCardRequired
Id: implant-card-required
Title: "Implant Card Required"
Description: "Whether an implant card and information for the patient must be supplied with the device (true), or the device is exempt (false), for example under MDR Art. 18(3)."
* ^status = #draft
* ^experimental = true
* ^context[0].type = #element
* ^context[0].expression = "DeviceDefinition"
* value[x] only boolean
* valueBoolean 1..1

Extension: SubstanceHazard
Id: substance-hazard
Title: "Substance Hazard"
Description: "Hazard class of a substance in a device material that triggers a labeling obligation, for example a CMR 1A/1B or endocrine-disrupting substance above 0.1 % w/w (MDR Annex I 10.4.5). Information elements L19 and P10."
* ^status = #draft
* ^experimental = true
* ^context[0].type = #element
* ^context[0].expression = "DeviceDefinition.material"
* value[x] only CodeableConcept
* valueCodeableConcept 1..1
* valueCodeableConcept from SubstanceHazardClassVS (extensible)
