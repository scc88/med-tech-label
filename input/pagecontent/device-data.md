This page covers level 2: the facts stated in labeling, held as data in the resources below. They travel in the same Bundle as the labeling document, which references them from `Composition.subject` and `section.entry`; at level 3, phrases in the narrative link to individual fields. Two levels of identity apply:

* **UDI-DI level - the device model.** Everything that is the same for every unit: names, catalogue number, class, materials, storage, safety characteristics, links to the eIFU and patient information. One [DeviceDefinition](StructureDefinition-DeviceDefinition-device-elabel.html) per model, owned by the manufacturer.
* **UDI-PI level - the produced unit.** Lot, serial number, manufacture and expiry dates. A [Device](StructureDefinition-Device-device-elabel.html) per lot (behind a printed label) or per serialized unit (an implant), pointing to its DeviceDefinition.

### DeviceDefinition: the label elements and where they go

<table class="grid">
<thead><tr><th>Label element</th><th>DeviceDefinition element</th></tr></thead>
<tbody>
<tr><td>UDI-DI, Basic UDI-DI</td><td><code>udiDeviceIdentifier</code>, <code>regulatoryIdentifier</code> (type <code>basic</code>)</td></tr>
<tr><td>Trade name, description</td><td><code>deviceName</code> (registered-name, user-friendly-name), <code>description</code></td></tr>
<tr><td>Catalogue number (REF)</td><td><code>partNumber</code></td></tr>
<tr><td>Medical device symbol, risk class</td><td><code>classification</code> (<a href="CodeSystem-device-regulatory-class.html">regulatory class</a>; EMDN to follow)</td></tr>
<tr><td>Manufacturer</td><td><code>manufacturer</code> → Organization</td></tr>
<tr><td>Authorised representative</td><td><code>extension[authorisedRepresentative]</code> → Organization</td></tr>
<tr><td>Storage limits, keep dry, shelf life</td><td><code>shelfLifeStorage</code></td></tr>
<tr><td>Single use, do not resterilize, damaged package, MR Conditional</td><td><code>safety</code> (coded with <a href="CodeSystem-iso15223-symbol.html">ISO 15223-1 references</a>)</td></tr>
<tr><td>Sterile barrier system, packaged quantity</td><td><code>packaging.type</code>, <code>packaging.count</code></td></tr>
<tr><td>Implant material, hazardous substances</td><td><code>material</code> + <code>extension[substanceHazard]</code></td></tr>
<tr><td>Size, sterilization method, Rx only, country of origin</td><td><code>property</code> (<a href="CodeSystem-device-property-type.html">property types</a>)</td></tr>
<tr><td>eIFU address, patient information website</td><td><code>guideline.relatedArtifact</code></td></tr>
<tr><td>Intended use, indications, contraindications, warnings</td><td><code>guideline</code></td></tr>
<tr><td>Implant card required or exempt</td><td><code>extension[implantCardRequired]</code></td></tr>
</tbody>
</table>

See the example [DeviceDefinition](DeviceDefinition-ultra-implantable-hh-4617.html).

### Device images

An image of the device itself (photo, technical drawing) is held once as a [DocumentReference](http://hl7.org/fhir/R5/documentreference.html) with type `device-image` ([document types](CodeSystem-device-labeling-document-type.html)), `subject` = the DeviceDefinition, and the image in `content.attachment`. In a document Bundle the attachment URL is the fullUrl of a `Binary` entry holding the image data, and the section narrative shows it with `<img src>` set to that fullUrl. Images that are part of one document only (artwork, figures) are contained in the Composition instead; see [Images](structure.html#images).

Example: the [device drawing](Bundle-mtl-manufacturer-master-data.html) in the manufacturer master data, used by the [implant label](Bundle-mtl-implant-label.html).

### Organizations and the certificate

Every economic operator named in labeling is an [Organization](StructureDefinition-Organization-device-elabel.html) with its registration number (for example the EU Single Registration Number) as `identifier`. The CE marking with notified body number on the label is backed by a `RegulatedAuthorization` whose `subject` is the DeviceDefinition and whose `regulator` is the notified body.

### Production data

The UDI carrier printed on a label combines the UDI-DI with production identifiers. In FHIR the carrier is read into `Device.udiCarrier` (`carrierHRF`, `carrierAIDC`) and its parts into `lotNumber`, `serialNumber` and `expirationDate`:

<table class="grid">
<thead><tr><th>GS1 AI</th><th>Meaning</th><th>Device element</th></tr></thead>
<tbody>
<tr><td>(01)</td><td>UDI-DI (GTIN)</td><td><code>udiCarrier.deviceIdentifier</code></td></tr>
<tr><td>(17)</td><td>Expiry date</td><td><code>expirationDate</code></td></tr>
<tr><td>(10)</td><td>Lot</td><td><code>lotNumber</code></td></tr>
<tr><td>(21)</td><td>Serial number</td><td><code>serialNumber</code></td></tr>
</tbody>
</table>

Examples: [lot behind the label](Device-lot-123456789.html), [implanted unit](Device-implant-gm0004521.html).
