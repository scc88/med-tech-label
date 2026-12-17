ValueSet: DeviceLabelingDocumentTypeVS
Id: device-labeling-document-type
Title: "Medical Device Labeling Document Type"
Description: "Types of medical device labeling document."
* ^status = #draft
* ^experimental = true
* include codes from system $doc-type

ValueSet: DeviceLabelingSectionVS
Id: device-labeling-section
Title: "Medical Device Labeling Section"
Description: "Section codes for medical device labeling documents."
* ^status = #draft
* ^experimental = true
* include codes from system $section

ValueSet: DeviceRegulatoryClassVS
Id: device-regulatory-class
Title: "Medical Device Regulatory Risk Class"
Description: "Regulatory risk classes for medical devices and IVDs."
* ^status = #draft
* ^experimental = true
* include codes from system $risk-class

ValueSet: DevicePropertyTypeVS
Id: device-property-type
Title: "Device Property Type"
Description: "Property types for DeviceDefinition.property."
* ^status = #draft
* ^experimental = true
* include codes from system $prop

ValueSet: SubstanceHazardClassVS
Id: substance-hazard-class
Title: "Substance Hazard Class"
Description: "Hazard classes for substances in device materials."
* ^status = #draft
* ^experimental = true
* include codes from system $hazard
