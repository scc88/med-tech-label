This page lists every resource used for device eLabeling and its role, then the steps to build the documents for a device.

### Resources and their roles

<table class="grid">
<thead><tr><th>Resource</th><th>Profile</th><th>Role</th><th>Owner</th></tr></thead>
<tbody>
<tr><td>CodeSystem</td><td><a href="CodeSystem-labeling-information-element.html">labeling-information-element</a></td><td>The common list of information elements: section codes (level 1) and link targets (level 3)</td><td>Framework governance</td></tr>
<tr><td>DeviceDefinition</td><td><a href="StructureDefinition-DeviceDefinition-device-elabel.html">DeviceDefinition - Device eLabel</a></td><td>The device model at UDI-DI level: names, REF, class, materials, storage, safety, links to eIFU and patient information</td><td>Manufacturer</td></tr>
<tr><td>Organization</td><td><a href="StructureDefinition-Organization-device-elabel.html">Organization - Labeling</a></td><td>Manufacturer, authorised representative, notified body, healthcare institution</td><td>Each organization</td></tr>
<tr><td>RegulatedAuthorization</td><td>base</td><td>The certificate behind the CE marking (notified body number)</td><td>Manufacturer / notified body</td></tr>
<tr><td>Device</td><td><a href="StructureDefinition-Device-device-elabel.html">Device - Production Record and Implanted Unit</a></td><td>A lot behind a printed label, or a serialized implanted unit: UDI-PI values</td><td>Manufacturer (production) / hospital</td></tr>
<tr><td>Bundle</td><td><a href="StructureDefinition-Bundle-device-elabel.html">Bundle - Device eLabel</a></td><td>One labeling document in one language</td><td>Manufacturer</td></tr>
<tr><td>Composition</td><td><a href="StructureDefinition-Composition-device-elabel.html">Base</a>: <a href="StructureDefinition-Composition-label.html">Label</a>, <a href="StructureDefinition-Composition-ifu.html">IFU</a>, <a href="StructureDefinition-Composition-patient-information.html">Patient information</a>, <a href="StructureDefinition-Composition-implant-card.html">Implant card</a></td><td>One per labeling document, told apart by <code>type</code>: metadata and coded sections (level 1); <code>textLink</code> on section narrative (level 3). A completed implant card has the patient as subject.</td><td>Manufacturer; hospital for a completed implant card</td></tr>
<tr><td>DocumentReference, Binary</td><td>base</td><td>Device image (photo, drawing) about the DeviceDefinition, held once; the Binary carries the image data (level 2). Images that are part of one document are contained Binary resources in the Composition (level 1).</td><td>Manufacturer</td></tr>
<tr><td>Bundle</td><td><a href="StructureDefinition-Bundle-implant-card-record.html">Bundle - Implant Card Record</a></td><td>The completed implant card for one patient</td><td>Hospital</td></tr>
<tr><td>DeviceAssociation</td><td><a href="StructureDefinition-DeviceAssociation-implant.html">DeviceAssociation - Implant</a></td><td>The implanted unit in this patient and body site, from a date</td><td>Hospital</td></tr>
<tr><td>Procedure</td><td><a href="StructureDefinition-Procedure-implantation.html">Procedure - Implantation</a></td><td>When, where and by whom the device was implanted</td><td>Hospital</td></tr>
<tr><td>Provenance, DocumentReference</td><td>base</td><td>Who completed the record from which UDI; the patient information revision at implantation</td><td>Hospital</td></tr>
</tbody>
</table>

### Extensions

<table class="grid">
<thead><tr><th>Extension</th><th>On</th><th>Why</th></tr></thead>
<tbody>
<tr><td><a href="StructureDefinition-authorised-representative.html">Authorised Representative</a></td><td>DeviceDefinition</td><td>R5 has no element for the authorised representative named on the label (element L18)</td></tr>
<tr><td><a href="StructureDefinition-implant-card-required.html">Implant Card Required</a></td><td>DeviceDefinition</td><td>Records whether an implant card applies or the device is exempt (MDR Art. 18(3))</td></tr>
<tr><td><a href="StructureDefinition-substance-hazard.html">Substance Hazard</a></td><td>DeviceDefinition.material</td><td>CMR 1A/1B or endocrine-disrupting substance above 0.1 % w/w (elements L19, P10)</td></tr>
<tr><td><a href="http://hl7.org/fhir/extensions/StructureDefinition-textLink.html">textLink</a> (FHIR extensions pack)</td><td>Composition.section.text</td><td>Level 3: links a phrase or image in the narrative to the resource and element it shows</td></tr>
</tbody>
</table>

### Steps

1. **Select the elements that apply.** Answer the [applicability criteria](CodeSystem-applicability-criterion.html) for the device; the elements whose `applies-when` rule holds form its template. See [Information Elements](information-elements.html).
2. **Enter the device data once.** Create the Organizations, the DeviceDefinition (with UDI-DI, materials, storage, safety and links) and, where needed, the RegulatedAuthorization. See [Device and Production Data](device-data.html).
3. **Build each labeling document (level 1).** For each artefact create a Composition with `type`, `subject` = the DeviceDefinition, `identifier`, `version`, `language`, and one section per heading, coded with an information element and carrying the approved text. Add images that are part of the document as contained Binary resources. See [Labeling Documents](structure.html).
4. **Add the data (level 2).** Put the DeviceDefinition, Organizations, Device, RegulatedAuthorization and any device images (DocumentReference + Binary) in the document Bundle, and point `section.entry` to the data each section states.
5. **Link the text (level 3).** Give each phrase that states a value an `id` and add a `textLink` from it to the resource and element. See [Linking text to data](structure.html#links).
6. **Publish and revise.** Publish at a persistent identifier; for a revision keep the identifier, increment `version` and add `relatesTo` (`replaces`).
7. **At implantation** (implants only), the hospital records the implanted Device, DeviceAssociation, Procedure and Provenance and completes the implant card. See [Implant Card](implant-card.html).
