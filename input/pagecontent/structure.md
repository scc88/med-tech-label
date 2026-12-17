Every labeling artefact - label, IFU, information for the patient, SSCP - is a FHIR document: a `Bundle` of type `document` whose first entry is a `Composition`.

```
Bundle (type = document)                        Bundle - Device eLabel
 ├─ Composition                                 Composition - Label | IFU | Patient information      LEVEL 1
 │    ├─ type        label | ifu | patient-information | implant-card | sscp ...
 │    ├─ identifier  persistent across versions
 │    ├─ version     revision
 │    ├─ subject  →  DeviceDefinition (completed implant card: Patient)
 │    ├─ author   →  Organization (manufacturer)
 │    ├─ language    en | de | fr | ...
 │    ├─ relatesTo   replaces (earlier revision)
 │    ├─ contained   Binary: images that are part of this document
 │    └─ section[]   title · code = information element · text = approved narrative · entry → data
 │                   text may carry textLink extensions                                       LEVEL 3
 ├─ DeviceDefinition (1..*)                                                                   LEVEL 2
 ├─ Organization (1..*)      manufacturer, authorised representative, notified body
 ├─ Device (0..*)            production record behind a printed label
 ├─ RegulatedAuthorization (0..*)
 ├─ DocumentReference (0..*) device image (photo, drawing) about the DeviceDefinition
 └─ Binary (0..*)            image data of a device image, shown by its fullUrl
```

### Document types

Every labeling document is the same kind of resource: a Composition on the base profile [Composition - Device eLabel](StructureDefinition-Composition-device-elabel.html). The document types differ only in `Composition.type`, the section codes they use and, for a completed implant card, the subject.

<table class="grid">
<thead><tr><th>Artefact</th><th>Profile</th><th>Section codes</th><th>Example</th></tr></thead>
<tbody>
<tr><td>Label</td><td><a href="StructureDefinition-Composition-label.html">Composition - Label</a></td><td><a href="ValueSet-label-information-element.html">Label information elements</a>; every section has an <code>entry</code> to its data</td><td><a href="Bundle-mtl-implant-label.html">Implant label</a></td></tr>
<tr><td>Instructions for use</td><td><a href="StructureDefinition-Composition-ifu.html">Composition - IFU</a></td><td><a href="ValueSet-device-labeling-section.html">Labeling sections</a> (to move to information elements)</td><td><a href="Bundle-Bundle-eifu-examplex-syringe.html">Syringe eIFU</a></td></tr>
<tr><td>Information for the patient</td><td><a href="StructureDefinition-Composition-patient-information.html">Composition - Patient Information</a></td><td><a href="ValueSet-patient-information-element.html">Patient information elements</a></td><td><a href="Bundle-mtl-patient-information-r1.html">r1</a>, <a href="Bundle-mtl-patient-information-r2.html">r2</a></td></tr>
<tr><td>SSCP</td><td>planned</td><td>planned</td><td>-</td></tr>
<tr><td>Implant card</td><td><a href="StructureDefinition-Composition-implant-card.html">Composition - Implant Card</a></td><td><a href="ValueSet-implant-card-information-element.html">Implant card elements</a></td><td><a href="Bundle-mtl-implant-card-record.html">Card record</a></td></tr>
</tbody>
</table>

### Levels in a document

The IG does not define a common content template across device types. A document is built up in three levels:

* **Level 1 - document, metadata and coded sections.** Every artefact has the same document-level metadata: type, device, identifier, version, language, status, author. Section headings and their order follow the manufacturer's document and differ by device; each section carries a code from the [information elements](information-elements.html), so the same content can be found in any device's documents. The wording inside a section stays as the approved narrative.
* **Level 2 - structured data.** The resources the document is about travel in the same Bundle. `Composition.subject` names the device model and `section.entry` points to the data a section states (an organization, a material, an MRI condition). See [Device and Production Data](device-data.html).
* **Level 3 - phrase-to-field links.** A phrase or image in the section narrative is linked to the field or resource it shows, with the [textLink](http://hl7.org/fhir/extensions/StructureDefinition-textLink.html) extension on `section.text`.

### Linking text to data (level 3) {#links}

`textLink` has three parts: `htmlid`, the `id` of an element in the narrative; `data`, a reference to the resource (relative, or absolute with an optional `#id`); and an optional `selector`, a FHIRPath expression that picks the element in that resource. The selector means the device resources do not need `id`s on their elements.

```json
"text": {
  "extension": [{
    "url": "http://hl7.org/fhir/StructureDefinition/textLink",
    "extension": [
      { "url": "htmlid",   "valueString": "l05-1" },
      { "url": "data",     "valueUri": "DeviceDefinition/ultra-implantable-hh-4617" },
      { "url": "selector", "valueString": "partNumber" }
    ]
  }],
  "status": "generated",
  "div": "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p><span id=\"l05-1\">UI-HH-4617</span></p></div>"
}
```

With the links, software can check that the text and the data agree, find every place a value appears when it changes (for example a new MRI limit or notified body), and regenerate or translate the phrase from the data. The [implant label](Bundle-mtl-implant-label.html) links every printed value; the [patient information](Bundle-mtl-patient-information-r1.html) links the alloy, the allergy contraindication, the MR Conditional statement and the cobalt CMR classification; the [implant card record](Bundle-mtl-implant-card-record.html) links the device, UDI, patient, date and hospital.

### Images {#images}

<table class="grid">
<thead><tr><th>Image</th><th>Where it is held</th><th>How the narrative shows it</th><th>Example</th></tr></thead>
<tbody>
<tr><td>Part of the document: artwork, figures, the printed UDI carrier (level 1)</td><td>Base64 <code>Binary</code> in <code>Composition.contained</code></td><td><code>&lt;img src="#udi-carrier"/&gt;</code></td><td>Label section L24</td></tr>
<tr><td>Of the device: photo, drawing, shared by several documents (level 2)</td><td><code>DocumentReference</code> (type <code>device-image</code>, subject = DeviceDefinition) whose attachment URL is a <code>Binary</code> entry in the Bundle</td><td><code>&lt;img src="<i>fullUrl of the Binary entry</i>"/&gt;</code>, plus a <code>textLink</code> from the <code>&lt;img&gt;</code> to the DocumentReference</td><td>Label section L02</td></tr>
</tbody>
</table>

A contained image stays with the Composition if a server stores the document's resources separately. A shared device image is held once, but a document that uses it renders only while the Bundle is kept whole; where that cannot be assumed, also include the image as a contained Binary. ISO 15223-1 symbols are not stored as images: the data holds the symbol code and the renderer draws the symbol.

### Versions and revisions {#versions}

A revision keeps the persistent `Composition.identifier`, increments `version`, and adds `relatesTo` with type `replaces` pointing to the earlier revision. Systems that need the content as it was at a point in time - for example the patient information at implantation - reference the specific revision; systems that need the current content resolve the persistent identifier.

Example: [revision 2](Bundle-mtl-patient-information-r2.html) of the patient information lowers the MRI limits for 3 T scanning and replaces [revision 1](Bundle-mtl-patient-information-r1.html), which the patient's implant card record still references.

### Language

One document is one language (`Composition.language`). Translations are sibling documents with the same identifier system, sections and codes.
