### Overview

A device eLabeling document is a FHIR `Bundle` of type `document`:

```
Bundle (type = document)                      Bundle - Device eLabel
 ├─ Composition                               Composition - Device eLabel
 │    ├─ type      = ifu | label | patient-information | implant-card | ...
 │    ├─ subject   → DeviceDefinition
 │    ├─ author    → Organization (manufacturer)
 │    ├─ language  = en | de | fr | ...
 │    └─ section[] (coded; may nest)
 ├─ DeviceDefinition (1..*)                   DeviceDefinition - Device eLabel
 │    ├─ udiDeviceIdentifier (UDI-DI)
 │    ├─ regulatoryIdentifier (e.g. Basic UDI-DI)
 │    ├─ classification (risk class)
 │    └─ guideline (structured intended use, contraindications, warnings)
 ├─ Organization (1..*)                       Organization - Device eLabel
 └─ Binary (0..*) - images referenced in section narrative
```

### Composition sections

Sections are coded from the [Medical Device Labeling Section](CodeSystem-device-labeling-section.html)
code system (extensible binding). The narrative (`section.text`) carries the human-readable content as
XHTML. Sections may nest via `section.section`.

### Text and data

As with ePI, the IG supports a progression:

1. **Structured document** - coded sections with narrative only.
2. **Structured document + device data** - the `DeviceDefinition` also carries structured data
   (UDI-DI, risk class, shelf life, storage, guideline) that is consistent with the narrative.
3. **Linked data** - sections reference structured resources via `section.entry` (for example
   a `ClinicalUseDefinition` for contraindications, whose R5 `subject` may be a `DeviceDefinition`).

The base IG currently profiles levels 1 and 2.

### Open issues

* Whether to align document types and section codes with IMDRF, ISO 20417 or LOINC document codes
* Representation of label symbols (ISO 15223-1) - coded vs. image vs. both
* Basic UDI-DI representation in `regulatoryIdentifier` (type coding)
* Device type coding (GMDN, EMDN) in `DeviceDefinition.classification`
* Linking eIFU to EUDAMED and GUDID records
