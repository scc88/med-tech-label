> **DRAFT - for discussion only.** This Implementation Guide is at an early stage (FMM 0). Content, profiles and code systems will change.

### Purpose

This Implementation Guide (IG) defines how the **labeling of a medical device** - the label, the
Instructions for Use (IFU / eIFU), patient information, implant card content and related documents -
is represented as a structured, machine-readable **FHIR R5 document**.

It is the medical device counterpart of the HL7 FHIR
[electronic Product Information (ePI) IG](https://build.fhir.org/ig/HL7/emedicinal-product-info/)
for medicinal products, and deliberately reuses the same document pattern (a `Bundle` of type
`document` whose first entry is a `Composition`) so that systems that already handle ePI can handle
device eLabeling with minimal change.

### Scope

In scope:

* The content of labeling documents for medical devices and in vitro diagnostic medical devices (IVDs)
* Identification of the device(s) the labeling applies to, including UDI-DI and regulatory identifiers
* The manufacturer and other economic operators named in the labeling
* Structured, coded sections so that content can be found, reused and compared across versions and languages

Not in scope (for now):

* Individual, serialized device instances (UDI-PI, lot, serial number) - see the FHIR `Device` resource
* Device registration / market authorization submissions
* Rendering and display requirements of specific portals or apps

### Key artifacts

| Profile | Role |
|---|---|
| [Bundle - Device eLabel](StructureDefinition-Bundle-device-elabel.html) | The eLabeling document as exchanged |
| [Composition - Device eLabel](StructureDefinition-Composition-device-elabel.html) | Document type, language, author and coded sections |
| [DeviceDefinition - Device eLabel](StructureDefinition-DeviceDefinition-device-elabel.html) | The device model being labelled, with UDI-DI |
| [Organization - Device eLabel](StructureDefinition-Organization-device-elabel.html) | Manufacturer and other economic operators |
{:.grid}

See the [example eIFU](Bundle-Bundle-eifu-examplex-syringe.html) for a fictional single-use syringe.

### Dependencies

{% include dependency-table.xhtml %}

### Cross-version analysis

{% include cross-version-analysis.xhtml %}

### Global profiles

{% include globals-table.xhtml %}

### IP statements

{% include ip-statements.xhtml %}
