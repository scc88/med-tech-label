# Electronic Medical Device Labeling (eLabeling) FHIR IG

DRAFT FHIR R5 Implementation Guide describing how to represent medical device labeling - the
label, Instructions for Use (IFU / eIFU), patient information, implant card content and related
documents - as structured, machine-readable FHIR documents.

It is the medical device counterpart of the HL7 FHIR
[ePI IG](https://build.fhir.org/ig/HL7/emedicinal-product-info/) for medicinal products.

| | |
|---|---|
| Package id | `hl7.fhir.uv.med-tech-label` |
| Canonical  | `http://hl7.org/fhir/uv/med-tech-label` |
| FHIR       | R5 (5.0.0) |
| Authoring  | FSH / SUSHI |

## Build

```bash
./_updatePublisher.sh   # first time: downloads publisher.jar into input-cache/
sushi .                 # compile FSH -> fsh-generated/
./_genonce.sh           # run the IG Publisher -> output/index.html
```

Requires Java 17+, Node 18+ and `npm install -g fsh-sushi`.

## Layout

```
input/fsh/profiles      Bundle, Composition, DeviceDefinition, Organization profiles
input/fsh/codesystems   Labeling document types, section codes
input/fsh/valuesets     ValueSets bound in the profiles
input/fsh/instances     Example eIFU document (fictional device)
input/pagecontent       Narrative pages
```
