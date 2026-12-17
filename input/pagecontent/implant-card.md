The implant card combines manufacturer data and patient data. MDR Article 18 requires the manufacturer to supply, with an implantable device that is not exempt, a card identifying the device and information for the patient; the healthcare institution completes the card with the patient's identity and gives it to the patient.

### Data owners

<table class="grid">
<thead><tr><th>Owner</th><th>Card fields</th><th>FHIR</th></tr></thead>
<tbody>
<tr><td>Manufacturer (UDI-DI level)</td><td>Device name and type, catalogue number, manufacturer name, address and website, website for patient information</td><td>DeviceDefinition, Organization - public master data</td></tr>
<tr><td>Production (UDI-PI level)</td><td>UDI in human-readable and AIDC form, lot or serial number</td><td>Device (the implanted unit)</td></tr>
<tr><td>Healthcare institution</td><td>Patient name or ID, date of implantation, healthcare institution</td><td>Patient, Procedure, DeviceAssociation, Organization - patient-identifiable</td></tr>
</tbody>
</table>

### Logical data architecture

The core relationship is **UDI-DI → device model → implant instance → applicable patient information**:

<table class="grid">
<thead><tr><th>Object</th><th>FHIR</th><th>Profile</th></tr></thead>
<tbody>
<tr><td>Patient</td><td>Patient</td><td>base</td></tr>
<tr><td>Implantation event</td><td>Procedure</td><td><a href="StructureDefinition-Procedure-implantation.html">Procedure - Implantation</a></td></tr>
<tr><td>Implant instance</td><td>Device + DeviceAssociation</td><td><a href="StructureDefinition-Device-device-elabel.html">Device</a>, <a href="StructureDefinition-DeviceAssociation-implant.html">DeviceAssociation - Implant</a></td></tr>
<tr><td>Implant device model context</td><td>DeviceDefinition</td><td><a href="StructureDefinition-DeviceDefinition-device-elabel.html">DeviceDefinition - Device eLabel</a></td></tr>
<tr><td>Patient information context</td><td>Composition (patient information), pinned by DocumentReference</td><td><a href="StructureDefinition-Composition-patient-information.html">Composition - Patient Information</a></td></tr>
<tr><td>Provenance</td><td>Provenance</td><td>base</td></tr>
</tbody>
</table>

The implant card is one more labeling document type: a [Composition - Implant Card](StructureDefinition-Composition-implant-card.html) on the same base profile as the label and the IFU. The completed card's subject is the patient, and it is packaged in a [Bundle - Implant Card Record](StructureDefinition-Bundle-implant-card-record.html). Its sections reference the manufacturer's DeviceDefinition and Organization **by absolute URL** on the manufacturer's server rather than copying them. The manufacturer's data is not duplicated.

See the example [implant card record](Bundle-mtl-implant-card-record.html).

### Design rules

* **Unambiguous identity.** UDI-DI, catalogue number and production identifiers identify the implant: `Device.udiCarrier`, `lotNumber`, `serialNumber`, `Device.definition`.
* **Controlled links.** Every maintained resource has a persistent identifier, version, language and status. Use persistent identifiers, not document URLs alone.
* **Clear ownership.** Manufacturer-controlled data is kept apart from data entered by the healthcare provider; `Provenance` records who completed the card, when, from which scanned UDI.
* **Traceability over time.** A `DocumentReference` pins the patient information revision that applied at implantation; the persistent identifier resolves to the current revision.
* **Multiple implants and revisions.** One Device and one DeviceAssociation per implanted unit; explantation ends the association (status `explanted`).

### Resolution and access {#resolution}

The card carries an identifier - for example a GS1 Digital Link with UDI-DI, lot and serial - that names the implanted unit. The proposal is that a resolver returns two layers:

* **Public layer**, for anyone with the UDI-DI: the DeviceDefinition, the eIFU and the current patient information.
* **Protected layer**, only for the patient and their care team (for example with SMART on FHIR scopes): the implant card record, with date, institution, body site and the revision applicable at implantation.

The resolver protocol itself is outside FHIR and is an open point for this IG.

### Exemptions

MDR Art. 18(3) exempts sutures, staples, dental fillings, dental braces, tooth crowns, screws, wedges, plates, wires, pins, clips and connectors. The [Implant Card Required](StructureDefinition-implant-card-required.html) extension records the outcome on the DeviceDefinition, and the `art18exempt` [criterion](CodeSystem-applicability-criterion.html) removes the card and patient information elements from the device's template.
