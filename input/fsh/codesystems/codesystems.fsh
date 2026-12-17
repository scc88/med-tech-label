CodeSystem: DeviceLabelingDocumentTypeCS
Id: device-labeling-document-type
Title: "Medical Device Labeling Document Type"
Description: "Types of document that make up the labeling of a medical device (label, instructions for use, patient information, implant card, etc.). Draft codes pending alignment with IMDRF and ISO 20417 terminology."
* ^status = #draft
* ^experimental = true
* ^caseSensitive = true
* ^content = #complete
* ^hierarchyMeaning = #is-a
* #label "Label" "Written, printed or graphic information appearing on the device itself, on the packaging of each unit or on the packaging of multiple devices."
* #ifu "Instructions for Use" "Information provided by the manufacturer to inform the user of the device's intended purpose and proper use and of any precautions to be taken. Covers both paper IFU and electronic IFU (eIFU)."
* #user-manual "User / Operator Manual" "Extended operating instructions, typically for active or capital equipment."
* #quick-reference "Quick Reference Guide" "Abbreviated instructions supplementing, but not replacing, the IFU."
* #service-manual "Service / Maintenance Manual" "Instructions for installation, maintenance, calibration and servicing, intended for technical personnel."
* #patient-information "Patient Information" "Information intended for patients or lay users of the device."
* #implant-card "Implant Card Information" "Information supplied with an implantable device for the patient, e.g. as required by EU MDR Article 18."
* #sscp "Summary of Safety and Clinical Performance" "Summary of safety and clinical performance for implantable and class III devices, e.g. as required by EU MDR Article 32."
* #sspp "Summary of Safety and Performance" "Summary of safety and performance for class C and D in vitro diagnostic devices, e.g. as required by EU IVDR Article 29."
* #field-safety-notice "Field Safety Notice" "Communication sent by a manufacturer to users in relation to a field safety corrective action. Included because it amends the effective labeling."
* #device-image "Device Image" "Photograph or drawing of a device model, held once and reused by the labeling documents of that model."

CodeSystem: DeviceLabelingSectionCS
Id: device-labeling-section
Title: "Medical Device Labeling Section"
Description: "Section codes for medical device labeling documents. The draft list is derived from the general content requirements for labels and instructions for use (e.g. EU MDR Annex I Chapter III section 23, ISO 20417) and will be aligned with IMDRF guidance."
* ^status = #draft
* ^experimental = true
* ^caseSensitive = true
* ^content = #complete
* #device-identification "Device Identification" "Device name, trade name, model, catalogue/reference number, UDI and variants covered by the document."
* #manufacturer-information "Manufacturer and Economic Operators" "Manufacturer, authorised representative, importer and their contact details and registration numbers."
* #intended-purpose "Intended Purpose" "Intended purpose / intended use, including intended users and target patient population."
* #indications "Indications" "Medical conditions or situations for which the device is indicated."
* #contraindications "Contraindications" "Situations in which the device must not be used."
* #warnings-precautions "Warnings and Precautions" "Warnings, precautions and measures to be taken by the user."
* #residual-risks "Residual Risks and Undesirable Side-Effects" "Residual risks, undesirable side-effects and complications."
* #clinical-benefits "Clinical Benefits" "Expected clinical benefits and, where relevant, link to the summary of safety and clinical performance."
* #device-description "Device Description" "Description of the device, principles of operation, components, materials and accessories."
* #performance-characteristics "Performance Characteristics" "Performance characteristics and technical specifications of the device."
* #preparation "Preparation and Installation" "Preparation, installation, calibration and checks required before use."
* #directions-for-use "Directions for Use" "Step-by-step instructions for operating or applying the device."
* #reprocessing "Cleaning, Disinfection, Sterilization and Reprocessing" "Sterility information, cleaning, disinfection, sterilization and reprocessing instructions, including restrictions on reuse."
* #maintenance "Maintenance" "Routine and preventive maintenance."
* #storage-handling "Storage, Handling and Shelf Life" "Storage and handling conditions and shelf life."
* #interactions "Interactions and Compatibility" "Interactions with other devices, medicinal products or the environment, including electromagnetic compatibility and MRI safety."
* #troubleshooting "Troubleshooting" "Error conditions, alarms and corrective actions."
* #disposal "Disposal" "Safe disposal of the device, its accessories and consumables."
* #symbols "Explanation of Symbols" "Glossary of symbols used on the label and in the IFU (e.g. ISO 15223-1)."
* #incident-reporting "Incident Reporting" "Instructions for reporting serious incidents to the manufacturer and competent authority."
* #patient-information "Information for the Patient" "Information to be passed on to the patient."
* #document-information "Document Information" "Date of issue or latest revision, document identifier and version."

CodeSystem: DeviceRegulatoryClassCS
Id: device-regulatory-class
Title: "Medical Device Regulatory Risk Class"
Description: "Regulatory risk classes for medical devices and in vitro diagnostic medical devices across selected jurisdictions. Placeholder pending an agreed external code system."
* ^status = #draft
* ^experimental = true
* ^caseSensitive = true
* ^content = #complete
* ^hierarchyMeaning = #is-a
* #eu-mdr "EU MDR class" "Classes under Regulation (EU) 2017/745."
  * #eu-mdr-I "EU MDR Class I"
  * #eu-mdr-Is "EU MDR Class I (sterile)"
  * #eu-mdr-Im "EU MDR Class I (measuring function)"
  * #eu-mdr-Ir "EU MDR Class I (reusable surgical instrument)"
  * #eu-mdr-IIa "EU MDR Class IIa"
  * #eu-mdr-IIb "EU MDR Class IIb"
  * #eu-mdr-III "EU MDR Class III"
* #eu-ivdr "EU IVDR class" "Classes under Regulation (EU) 2017/746."
  * #eu-ivdr-A "EU IVDR Class A"
  * #eu-ivdr-B "EU IVDR Class B"
  * #eu-ivdr-C "EU IVDR Class C"
  * #eu-ivdr-D "EU IVDR Class D"
* #us-fda "US FDA class" "Device classes under the US Federal Food, Drug, and Cosmetic Act."
  * #us-fda-1 "US FDA Class I"
  * #us-fda-2 "US FDA Class II"
  * #us-fda-3 "US FDA Class III"

CodeSystem: DevicePropertyTypeCS
Id: device-property-type
Title: "Device Property Type"
Description: "Types of DeviceDefinition.property used for labeling information that has no dedicated R5 element. Draft."
* ^status = #draft
* ^experimental = true
* ^caseSensitive = true
* ^content = #complete
* #diameter "Diameter" "Outer diameter of the device or component."
* #height "Height" "Height of the device or component."
* #length "Length" "Length of the device or component."
* #sterilization "Sterilization method" "Method used to sterilize the device (value coded with an ISO 15223-1 symbol reference)."
* #rx "Prescription status" "Prescription or professional-use restriction (for example US 21 CFR 801.109)."
* #origin "Country of origin" "Country of origin as declared on the label (value coded with ISO 3166)."

CodeSystem: SubstanceHazardClassCS
Id: substance-hazard-class
Title: "Substance Hazard Class"
Description: "Hazard classes of substances in device materials that trigger labeling obligations (EU MDR Annex I 10.4.5)."
* ^status = #draft
* ^experimental = true
* ^caseSensitive = true
* ^content = #complete
* #cmr-1a "CMR category 1A" "Carcinogenic, mutagenic or toxic to reproduction, category 1A (Regulation (EC) No 1272/2008), present above 0.1 % w/w."
* #cmr-1b "CMR category 1B" "Carcinogenic, mutagenic or toxic to reproduction, category 1B (Regulation (EC) No 1272/2008), present above 0.1 % w/w."
* #endocrine-disruptor "Endocrine-disrupting substance" "Substance with endocrine-disrupting properties, present above 0.1 % w/w."

CodeSystem: ApplicabilityCriterionCS
Id: applicability-criterion
Title: "Applicability Criterion"
Description: "Yes/no questions about a device that decide which labeling information elements apply. The applies-when property of the information elements is a boolean expression over these codes. Draft; in the MedTechLabel framework these answers would follow from the EMDN group and the regulatory profile of the device."
* ^status = #draft
* ^experimental = true
* ^caseSensitive = true
* ^content = #complete
* #always "Always" "Applies to every device."
* #sterile "Supplied sterile" "The device is placed on the market in a sterile condition."
* #implantable "Implantable" "The device is an implantable device."
* #art18exempt "Exempt from the implant card" "The implant is listed in MDR Art. 18(3) (sutures, staples, dental fillings, dental braces, tooth crowns, screws, wedges, plates, wires, pins, clips and connectors)."
* #mfrOutsideEU "Manufacturer outside the EU" "The manufacturer is not established in a Member State, so an EU authorised representative applies."
* #cmr "Contains CMR or endocrine-disrupting substances" "The device contains CMR 1A/1B or endocrine-disrupting substances above 0.1 % w/w."
* #mrConditional "MR Conditional" "The device is MR Conditional."
* #usMarket "Placed on the US market" "US-specific elements apply."
* #singleUse "Single use" "The device is intended for single use."
