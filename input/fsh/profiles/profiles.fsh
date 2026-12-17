// =====================================================================
// Bundle - the eLabeling document
// =====================================================================
Profile: BundleDeviceELabel
Parent: Bundle
Id: Bundle-device-elabel
Title: "Bundle - Device eLabel"
Description: "A FHIR document Bundle carrying one medical device labeling document (e.g. an eIFU). The first entry is the Composition; the remaining entries are the resources it references (device definitions, organizations, binaries for images)."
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
    binary 0..* MS
* entry[composition].resource only CompositionDeviceELabel
* entry[composition] ^short = "The labeling Composition (must be the first entry)"
* entry[deviceDefinition].resource only DeviceDefinitionELabel
* entry[deviceDefinition] ^short = "Device(s) covered by the labeling"
* entry[organization].resource only OrganizationELabel
* entry[organization] ^short = "Manufacturer and other economic operators"
* entry[binary].resource only Binary
* entry[binary] ^short = "Images (symbols, diagrams) referenced from section narrative"

// =====================================================================
// Composition - the labeling document itself
// =====================================================================
Profile: CompositionDeviceELabel
Parent: Composition
Id: Composition-device-elabel
Title: "Composition - Device eLabel"
Description: "The structure of a medical device labeling document: document type, the devices it applies to, language, author and a hierarchy of coded sections."
* ^status = #draft
* ^experimental = true
* identifier MS
* version MS
* version ^short = "Revision of the labeling document"
* status MS
* type MS
* type from DeviceLabelingDocumentTypeVS (extensible)
* type ^short = "Label | IFU | patient information | implant card | ..."
* subject 1..* MS
* subject only Reference(DeviceDefinitionELabel or Device)
* subject ^short = "Device(s) this labeling applies to"
* date MS
* date ^short = "Date of issue or latest revision"
* author 1..* MS
* author only Reference(OrganizationELabel)
* author ^short = "Manufacturer responsible for the labeling"
* title MS
* language 1..1 MS
* language ^short = "Language of the labeling text (BCP 47)"
* section 1..* MS
* section.title 1..1 MS
* section.code 1..1 MS
* section.code from DeviceLabelingSectionVS (extensible)
* section.text MS
* section.entry MS
* section.section MS
* section.section.title 1..1 MS
* section.section.code MS
* section.section.text MS

// =====================================================================
// DeviceDefinition - the device (model) being labelled
// =====================================================================
Profile: DeviceDefinitionELabel
Parent: DeviceDefinition
Id: DeviceDefinition-device-elabel
Title: "DeviceDefinition - Device eLabel"
Description: "The medical device model (catalogue-level, not an individual serialized unit) to which the labeling applies, with the identifiers needed to link labeling to UDI and regulatory databases."
* ^status = #draft
* ^experimental = true
* obeys edl-dd-1
* identifier MS
* udiDeviceIdentifier MS
* udiDeviceIdentifier ^short = "UDI-DI (basic device identifier) per issuing agency and jurisdiction"
* udiDeviceIdentifier.deviceIdentifier MS
* udiDeviceIdentifier.issuer MS
* udiDeviceIdentifier.jurisdiction MS
* regulatoryIdentifier MS
* regulatoryIdentifier ^short = "Regulatory identifiers such as EU Basic UDI-DI"
* manufacturer 1..1 MS
* manufacturer only Reference(OrganizationELabel)
* deviceName 1..* MS
* deviceName.name MS
* deviceName.type MS
* modelNumber MS
* partNumber MS
* classification MS
* classification ^short = "Regulatory risk class and/or device type"
* classification.type MS
* conformsTo MS
* conformsTo ^short = "Standards the device (and its labeling) conform to"
* packaging MS
* languageCode MS
* safety MS
* safety ^short = "Safety characteristics, e.g. MRI safety, latex"
* shelfLifeStorage MS
* guideline MS
* guideline ^short = "Structured indications, contraindications, warnings and intended use"
* guideline.intendedUse MS
* guideline.indication MS
* guideline.contraindication MS
* guideline.warning MS

Invariant: edl-dd-1
Description: "A labelled device SHALL carry at least one identifier: a UDI-DI, a regulatory identifier or a business identifier."
Severity: #error
Expression: "udiDeviceIdentifier.exists() or regulatoryIdentifier.exists() or identifier.exists()"

// =====================================================================
// Organization - manufacturer / economic operators
// =====================================================================
Profile: OrganizationELabel
Parent: Organization
Id: Organization-device-elabel
Title: "Organization - Device eLabel"
Description: "The manufacturer, authorised representative, importer or other economic operator named in the labeling."
* ^status = #draft
* ^experimental = true
* identifier MS
* identifier ^short = "e.g. EU Single Registration Number (SRN), FDA establishment identifier"
* type MS
* name 1..1 MS
* contact MS
* contact.address MS
* contact.telecom MS
