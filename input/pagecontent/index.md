> **DRAFT - for discussion only.** This Implementation Guide is at an early stage (FMM 0). Content, profiles and code systems will change. All example data is fictitious.

### Purpose

This Implementation Guide (IG) defines how the **labeling of a medical device or IVD** - the label, the instructions for use (IFU / eIFU), the implant card, the information supplied to the patient, the SSCP and related documents - is represented as governed, machine-readable **FHIR R5** data, linked to the device by its UDI.

Each labeling document is a FHIR document: a `Bundle` of type `document` whose first entry is a `Composition`.

An overview is on the **[How It Works](how-it-works.html)** page.

### Approach

There are three levels: a document, then the structured data it is about, then links between the text and that data. A list of information elements that is the same for every device supplies the codes.

<table class="grid">
<thead><tr><th>Level</th><th>What it adds</th><th>FHIR</th></tr></thead>
<tbody>
<tr><td><b>Common</b> Information elements</td><td>Every element required on the label (MDR Annex I 23.2), on the implant card (Art. 18), in the patient information, IFU and SSCP, defined once with its legal source, standard, owner, applicability rule and FHIR location. The same list for every device; device characteristics select which elements apply.</td><td><a href="CodeSystem-labeling-information-element.html">CodeSystem</a>, ValueSets, <a href="CodeSystem-applicability-criterion.html">applicability criteria</a></td></tr>
<tr><td><b>Level 1</b> Document, metadata and coded sections</td><td>Each artefact as a versioned document: one Composition per document, told apart by <code>type</code> (label, IFU, information for patients, implant card, SSCP), with device or patient as subject, identifier, version, status, author and language. Section headings and order follow the manufacturer's document; each section carries a code from the common list. Images that are part of the document are contained Binary resources.</td><td><a href="StructureDefinition-Bundle-device-elabel.html">Bundle</a>, <a href="StructureDefinition-Composition-device-elabel.html">Composition</a>, <code>section.code</code>, contained <code>Binary</code></td></tr>
<tr><td><b>Level 2</b> Structured data</td><td>The device model (UDI-DI), economic operators, certificate, production identifiers (UDI-PI) and device images, in the same Bundle and referenced from <code>Composition.subject</code> and <code>section.entry</code></td><td><a href="StructureDefinition-DeviceDefinition-device-elabel.html">DeviceDefinition</a>, <a href="StructureDefinition-Device-device-elabel.html">Device</a>, <a href="StructureDefinition-Organization-device-elabel.html">Organization</a>, RegulatedAuthorization, DocumentReference</td></tr>
<tr><td><b>Level 3</b> Phrase-to-field links</td><td>A phrase or image in the narrative is linked to the field or resource it shows, so text and data can be checked, updated and regenerated together</td><td><a href="http://hl7.org/fhir/extensions/StructureDefinition-textLink.html">textLink</a> extension on <code>section.text</code></td></tr>
<tr><td><b>Demonstrator</b></td><td>For a chosen use case (here: implants): the implanted unit, the patient, the implantation and provenance, which the completed implant card (a level 1 Composition) references. Optional, not required for other devices.</td><td><a href="StructureDefinition-DeviceAssociation-implant.html">DeviceAssociation</a>, <a href="StructureDefinition-Procedure-implantation.html">Procedure</a>, Device, Patient, Provenance</td></tr>
</tbody>
</table>

The common elements and levels 1 and 2 apply to all MDs and IVDs. Level 3 is used where narrative states values held as data.

### Use case 1: implant label and implant card

A fictitious class III humeral head for shoulder replacement: a sterile barrier label with 27 elements, an MDR Article 18 implant card completed by the hospital, and information for the patient that is revised after implantation. See [Use Cases](usecases.html) and the examples:

* [Implant label](Bundle-mtl-implant-label.html) - one coded section per label element, with textLink links and both image patterns
* [Information for the patient, revision 1](Bundle-mtl-patient-information-r1.html) and [revision 2](Bundle-mtl-patient-information-r2.html)
* [Implant card record](Bundle-mtl-implant-card-record.html) - created by the hospital at implantation
* [eIFU for a single-use syringe](Bundle-Bundle-eifu-examplex-syringe.html) - a simpler device

An interactive version of the same use case is available in the [FHIR for Global Regulatory Affairs showcase](https://scc88.github.io/fhir-ls-catalogue/standard-medtech-label.html).

### Scope

In scope: the content of labeling for MDs and IVDs; identification of the device by UDI; the economic operators named in labeling; coded structure so that content can be found, compared across versions and languages and reused; and, for implants, the link between the implanted unit, the patient and the applicable information.

Not in scope (for now): device registration and market authorization submissions; rendering requirements of specific portals or apps; the resolver protocol behind a UDI or implant card identifier (see [Implant Card](implant-card.html#resolution)).

### Dependencies

{% include dependency-table.xhtml %}

### Cross-version analysis

{% include cross-version-analysis.xhtml %}

### Global profiles

{% include globals-table.xhtml %}

### IP statements

{% include ip-statements.xhtml %}
