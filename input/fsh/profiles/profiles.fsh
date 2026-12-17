// =====================================================================
// LEVEL 1 - document containers (document, metadata, contained images)
// =====================================================================
Profile: BundleDeviceELabel
Parent: Bundle
Id: Bundle-device-elabel
Title: "Bundle - Device eLabel"
Description: "A FHIR document carrying one manufacturer labeling document (label, IFU, information for the patient, SSCP ...) in one language. The first entry is the Composition; the other entries are the resources it references: the device definition(s), the manufacturer and other economic operators, production records and images."
* ^status = #draft
* ^experimental = true
* identifier 1..1 MS
* identifier ^short = "Persistent business identifier of this labeling document version"
* type = #document (exactly)
* type MS
* timestamp 1..1 MS
* entry 2..* MS
* entry.fullUrl 1..1 MS
* entry.resource 1..1 MS
* entry ^slicing.discriminator.type = #type
* entry ^slicing.discriminator.path = "resource"
* entry ^slicing.rules = #open
* entry ^slicing.ordered = false
* entry ^slicing.description = "Slice by resource type"
* entry contains
    composition 1..1 MS and
    deviceDefinition 1..* MS and
    organization 1..* MS and
    device 0..* MS and
    regulatedAuthorization 0..* MS and
    documentReference 0..* MS and
    binary 0..* MS
* entry[composition].resource only CompositionDeviceELabel
* entry[composition] ^short = "The labeling Composition (must be the first entry)"
* entry[deviceDefinition].resource only DeviceDefinitionELabel
* entry[deviceDefinition] ^short = "Device model(s) covered by the labeling"
* entry[organization].resource only OrganizationELabel
* entry[organization] ^short = "Manufacturer and other economic operators"
* entry[device].resource only DeviceELabel
* entry[device] ^short = "Production record(s) supplying UDI-PI values printed on a label"
* entry[regulatedAuthorization].resource only RegulatedAuthorization
* entry[regulatedAuthorization] ^short = "Certificate behind the conformity marking (e.g. CE with notified body number)"
* entry[binary].resource only Binary
* entry[documentReference].resource only DocumentReference
* entry[documentReference] ^short = "Device images (photo, drawing) about the device model, shared by several documents"
* entry[binary] ^short = "Image data of a shared device image; the section narrative shows it with <img src> = this entry's fullUrl"

Profile: BundleImplantCardRecord
Parent: Bundle
Id: Bundle-implant-card-record
Title: "Bundle - Implant Card Record"
Description: "The completed implant card for one patient and one implanted device, as created by the healthcare institution at implantation. Patient-identifiable: it lives on the healthcare side and references the manufacturer's public device data by absolute URL instead of copying it."
* ^status = #draft
* ^experimental = true
* identifier 1..1 MS
* identifier ^short = "Persistent identifier of the implant card record (the access identifier)"
* type = #document (exactly)
* type MS
* timestamp 1..1 MS
* entry 3..* MS
* entry.fullUrl 1..1 MS
* entry.resource 1..1 MS
* entry ^slicing.discriminator.type = #type
* entry ^slicing.discriminator.path = "resource"
* entry ^slicing.rules = #open
* entry ^slicing.ordered = false
* entry ^slicing.description = "Slice by resource type"
* entry contains
    composition 1..1 MS and
    patient 1..1 MS and
    device 1..* MS and
    association 1..* MS and
    procedure 0..* MS and
    organization 0..* MS and
    documentReference 0..* MS and
    provenance 0..* MS
* entry[composition].resource only CompositionImplantCard
* entry[patient].resource only Patient
* entry[device].resource only DeviceELabel
* entry[device] ^short = "The implanted unit(s): UDI-DI with lot, serial and expiry"
* entry[association].resource only DeviceAssociationImplant
* entry[procedure].resource only ProcedureImplantation
* entry[organization].resource only OrganizationELabel
* entry[organization] ^short = "Healthcare institution that implanted the device"
* entry[documentReference].resource only DocumentReference
* entry[documentReference] ^short = "Patient information as applicable at implantation (version pinned)"
* entry[provenance].resource only Provenance

// =====================================================================
// LEVEL 1 - Compositions: metadata and coded sections; LEVEL 3 - textLink on section.text
// =====================================================================
Profile: CompositionDeviceELabel
Parent: Composition
Id: Composition-device-elabel
Title: "Composition - Device eLabel"
Description: "Common structure of every labeling document (level 1): document type, what it is about, persistent identifier, version, language, author and a hierarchy of coded sections whose narrative stays as approved text. One Composition type per artefact (Composition.type): label, IFU, information for patients, implant card, SSCP. Specialised by the label, IFU, patient information and implant card profiles."
* ^status = #draft
* ^experimental = true
* identifier 1..* MS
* identifier ^short = "Persistent identifier of the document across versions"
* version MS
* version ^short = "Revision of the labeling document"
* status MS
* type MS
* type from DeviceLabelingDocumentTypeVS (extensible)
* type ^short = "Label | IFU | patient information | implant card | SSCP | ..."
* subject 1..* MS
* subject only Reference(DeviceDefinitionELabel or DeviceELabel or Patient)
* subject ^short = "Device model(s) the labeling applies to; the patient for a completed implant card"
* date MS
* date ^short = "Date of issue or latest revision"
* author 1..* MS
* author only Reference(OrganizationELabel or Practitioner or PractitionerRole)
* author ^short = "Manufacturer responsible for the labeling; the healthcare provider for a completed implant card"
* title MS
* language 1..1 MS
* language ^short = "Language of the labeling text (BCP 47)"
* relatesTo MS
* relatesTo ^short = "Earlier revision this document replaces"
* contained ^short = "Images that are part of this document (artwork, figures), as Base64 Binary, shown from section narrative with <img src=\"#id\">"
* section 1..* MS
* section.title 1..1 MS
* section.code 1..1 MS
* section.code ^short = "Information element or section code"
* section.text MS
* section.text ^comment = "Level 3: a phrase or image in the narrative can carry the textLink extension (http://hl7.org/fhir/StructureDefinition/textLink) to the resource and element it shows."
* section.entry MS
* section.entry ^short = "The data the section states (device definition, organization, production record)"
* section.section MS

Profile: CompositionLabel
Parent: CompositionDeviceELabel
Id: Composition-label
Title: "Composition - Label"
Description: "A label (on the device, the sterile barrier system or the packaging) as a document: one section per label information element, with the value as printed in the narrative and a reference to the data it comes from."
* ^status = #draft
* ^experimental = true
* type = $doc-type#label
* section.code from LabelInformationElementVS (extensible)
* section.entry 1..* MS

Profile: CompositionIFU
Parent: CompositionDeviceELabel
Id: Composition-ifu
Title: "Composition - Instructions for Use"
Description: "Instructions for use (paper or eIFU) with coded sections. The approved wording stays as narrative inside each section."
* ^status = #draft
* ^experimental = true
* type = $doc-type#ifu
* section.code from DeviceLabelingSectionVS (extensible)

Profile: CompositionPatientInformation
Parent: CompositionDeviceELabel
Id: Composition-patient-information
Title: "Composition - Information for the Patient"
Description: "Information supplied to the patient with an implanted device (for example MDR Art. 18(1)(b)-(d)), with sections coded by information element. Versioned: a new revision replaces the earlier one through relatesTo, so a patient record can keep the revision that applied at implantation."
* ^status = #draft
* ^experimental = true
* type = $doc-type#patient-information
* version 1..1
* section.code from PatientInformationElementVS (extensible)

Profile: CompositionImplantCard
Parent: CompositionDeviceELabel
Id: Composition-implant-card
Title: "Composition - Implant Card"
Description: "The implant card (MDR Art. 18) as one more labeling document type. The manufacturer supplies the device content (device name and type, REF, UDI, manufacturer, website for patient information). The healthcare provider completes it at implantation with the patient, the date and the institution; the completed card's subject is the patient and device data is referenced, not copied."
* ^status = #draft
* ^experimental = true
* identifier ^short = "Access identifier printed on the card"
* type = $doc-type#implant-card
* subject 1..1
* subject only Reference(DeviceDefinitionELabel or Patient)
* subject ^short = "The device model (card content supplied by the manufacturer) or the patient (completed card)"
* date ^short = "Date the card was completed (normally the implantation date)"
* author ^short = "Manufacturer (card content) or healthcare institution or provider (completed card)"
* section.code from ImplantCardInformationElementVS (extensible)

// =====================================================================
// LEVEL 2 - structured data: device, production and organization data
// =====================================================================
Profile: DeviceDefinitionELabel
Parent: DeviceDefinition
Id: DeviceDefinition-device-elabel
Title: "DeviceDefinition - Device eLabel"
Description: "The device model (UDI-DI level) to which labeling applies: identifiers, names, classification, materials, storage, safety characteristics and the links to its eIFU and patient information. Manufacturer master data."
* ^status = #draft
* ^experimental = true
* obeys edl-dd-1
* extension contains
    AuthorisedRepresentative named authorisedRepresentative 0..* MS and
    ImplantCardRequired named implantCardRequired 0..1 MS
* identifier MS
* udiDeviceIdentifier MS
* udiDeviceIdentifier ^short = "UDI-DI per issuing agency and jurisdiction"
* udiDeviceIdentifier.deviceIdentifier MS
* udiDeviceIdentifier.issuer MS
* udiDeviceIdentifier.jurisdiction MS
* regulatoryIdentifier MS
* regulatoryIdentifier ^short = "Regulatory identifiers such as the EU Basic UDI-DI"
* description MS
* manufacturer 1..1 MS
* manufacturer only Reference(OrganizationELabel)
* deviceName 1..* MS
* deviceName.name MS
* deviceName.type MS
* modelNumber MS
* partNumber MS
* partNumber ^short = "Catalogue number (REF)"
* classification MS
* classification ^short = "Regulatory risk class and device type (e.g. EMDN)"
* classification.type MS
* conformsTo MS
* conformsTo ^short = "Standards the device and its labeling conform to"
* packaging MS
* packaging.type MS
* packaging.count MS
* languageCode MS
* safety MS
* safety ^short = "Safety characteristics shown as symbols: MR status, single use, do not resterilize ..."
* shelfLifeStorage MS
* property MS
* property.type from DevicePropertyTypeVS (extensible)
* material MS
* material.extension contains SubstanceHazard named substanceHazard 0..* MS
* guideline MS
* guideline ^short = "Intended use, indications, contraindications, warnings and links to eIFU and patient information"
* guideline.intendedUse MS
* guideline.indication MS
* guideline.contraindication MS
* guideline.warning MS
* guideline.relatedArtifact MS

Invariant: edl-dd-1
Description: "A labelled device SHALL carry at least one identifier: a UDI-DI, a regulatory identifier or a business identifier."
Severity: #error
Expression: "udiDeviceIdentifier.exists() or regulatoryIdentifier.exists() or identifier.exists()"

Profile: DeviceELabel
Parent: Device
Id: Device-device-elabel
Title: "Device - Production Record and Implanted Unit"
Description: "A device at production-identifier level (UDI-PI): a lot behind a printed label, or the serialized unit implanted in a patient. It points to its DeviceDefinition and carries the UDI as read from the label."
* ^status = #draft
* ^experimental = true
* obeys edl-dev-1
* status MS
* definition 1..1 MS
* definition only CodeableReference(DeviceDefinitionELabel)
* definition ^short = "The device model (UDI-DI level)"
* udiCarrier MS
* udiCarrier.deviceIdentifier MS
* udiCarrier.issuer MS
* udiCarrier.jurisdiction MS
* udiCarrier.carrierAIDC MS
* udiCarrier.carrierHRF MS
* manufactureDate MS
* expirationDate MS
* lotNumber MS
* serialNumber MS

Invariant: edl-dev-1
Description: "A production record SHALL carry a UDI carrier or at least one production identifier (lot or serial number)."
Severity: #error
Expression: "udiCarrier.exists() or lotNumber.exists() or serialNumber.exists()"

Profile: OrganizationELabel
Parent: Organization
Id: Organization-device-elabel
Title: "Organization - Labeling"
Description: "The manufacturer, authorised representative, importer, notified body or healthcare institution named in labeling or an implant card."
* ^status = #draft
* ^experimental = true
* identifier MS
* identifier ^short = "e.g. EU Single Registration Number (SRN), notified body number"
* type MS
* name 1..1 MS
* contact MS
* contact.address MS
* contact.telecom MS

// =====================================================================
// Demonstrator depth - the implant on the healthcare side
// =====================================================================
Profile: DeviceAssociationImplant
Parent: DeviceAssociation
Id: DeviceAssociation-implant
Title: "DeviceAssociation - Implant"
Description: "Links an implanted unit to the patient and body site, from the implantation date. An explant or revision ends the association (status explanted) so the history is kept."
* ^status = #draft
* ^experimental = true
* device only Reference(DeviceELabel)
* status MS
* subject 1..1 MS
* subject only Reference(Patient)
* bodyStructure MS
* period 1..1 MS
* period.start 1..1 MS
* period.start ^short = "Date of implantation"
* period.end MS
* period.end ^short = "Date of explantation"

Profile: ProcedureImplantation
Parent: Procedure
Id: Procedure-implantation
Title: "Procedure - Implantation"
Description: "The implantation event: when, where and by whom the device was implanted."
* ^status = #draft
* ^experimental = true
* status MS
* code MS
* subject only Reference(Patient)
* subject MS
* occurrence[x] 1..1 MS
* performer MS
* performer.actor MS
* bodySite MS
* focalDevice 1..* MS
* focalDevice.action MS
* focalDevice.manipulated only Reference(DeviceELabel)
