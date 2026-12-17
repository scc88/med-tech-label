# Electronic Medical Device Labeling (eLabeling) FHIR IG

DRAFT FHIR R5 Implementation Guide describing how to represent medical device labeling - the
label, Instructions for Use (IFU / eIFU), patient information, implant card content and related
documents - as structured, machine-readable FHIR documents.

**Current build:** https://build.fhir.org/ig/scc88/med-tech-label/branches/main/en/index.html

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
input/fsh/profiles      Profiles (Bundle, Composition x5, DeviceDefinition, Device, DeviceAssociation,
                        Procedure, Organization) and extensions
input/fsh/codesystems   Terminology; information-elements.fsh is GENERATED (master matrix + value sets)
input/fsh/valuesets     ValueSets bound in the profiles
input/fsh/instances     Example eIFU for a simple device (FSH)
input/examples          Implant use case examples (GENERATED JSON, registered in sushi-config.yaml)
input/includes          information-elements-table.xhtml (GENERATED)
input/images            How It Works diagrams (SVG)
input/pagecontent       Narrative pages
```

## Generated content

`input/examples/*.json`, `input/fsh/codesystems/information-elements.fsh` and
`input/includes/information-elements-table.xhtml` are generated from one source, together with the
FHIR for Global Regulatory Affairs showcase. The generator is maintained outside this repository.
Edit the generator, not the generated files.
