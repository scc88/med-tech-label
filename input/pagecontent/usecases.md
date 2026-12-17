> Draft use cases, following the use case template of the MedTechLabel framework work (narrative, actors, triggers, preconditions, outcomes, variations). To be refined with subject matter experts.

### UC1 - Implant label and implant card for patient access

#### Narrative

A manufacturer places a sterile, implantable class III device (a humeral head for anatomic shoulder replacement) on the market. Its sterile barrier label carries the information required by MDR Annex I 23.2 and 23.3, and an implant card and information for the patient are supplied under MDR Article 18. At implantation the hospital scans the UDI from the carton, completes the implant card and gives it to the patient. Afterwards the patient, and any clinician treating them, can use the card to reach information about the specific implanted device that is current, in their language, and traceable to what applied on the day of surgery.

The use case involves many information elements, three data owners (manufacturer, production, hospital) and users ranging from regulators to patients.

#### Actors

<table class="grid">
<thead><tr><th>Actor</th><th>Role</th></tr></thead>
<tbody>
<tr><td>Manufacturer</td><td>Defines the device model, authors the label, IFU and patient information, revises them over time</td></tr>
<tr><td>Notified body</td><td>Reviews the labeling as part of the technical documentation; issues the certificate behind the CE marking</td></tr>
<tr><td>EUDAMED / UDI database</td><td>Holds the UDI-DI, Basic UDI-DI and the link to the eIFU</td></tr>
<tr><td>Healthcare institution</td><td>Implants the device, records the implanted unit and completes the implant card</td></tr>
<tr><td>Patient (recipient)</td><td>Holds the card; reads device and safety information over the lifetime of the implant</td></tr>
<tr><td>Treating clinician (e.g. radiographer)</td><td>Checks implant information before a procedure, for example an MRI scan</td></tr>
</tbody>
</table>

#### Triggering events

* A new device model is placed on the market (labeling created).
* The device is implanted (implant card completed).
* The patient or a clinician scans or enters the card identifier (information retrieved).
* The manufacturer revises the patient information, for example new MRI conditions (revision published).

#### Preconditions

* The device has a UDI-DI and the label carries a UDI carrier with production identifiers.
* The device is not exempt from the implant card (MDR Art. 18(3) lists sutures, staples, dental fillings, dental braces, tooth crowns, screws, wedges, plates, wires, pins, clips and connectors).
* The manufacturer publishes its labeling at persistent identifiers.

#### Outcomes and post-conditions

* The label, the card and the patient information are rendered from the same governed data.
* The hospital holds an implant card record that identifies the implanted unit unambiguously and references, rather than copies, the manufacturer's data.
* The patient can see current information and what applied at implantation; patient-identifiable data is accessible only to the patient and their care team.

#### Variations and exceptions

* **Exempt implant** (for example a bone screw): no implant card or patient information; the label still applies.
* **Manufacturer established in the EU**: no authorised representative element.
* **Multiple implants** in one procedure: one Device and one DeviceAssociation per implanted unit, one card record per unit or per system.
* **Revision surgery**: the earlier DeviceAssociation ends (status `explanted`); a new one starts.
* **Language**: the patient information is published per language; the card resolves to the patient's language.

#### FHIR artifacts

[Implant label](Bundle-mtl-implant-label.html) · [Patient information r1](Bundle-mtl-patient-information-r1.html) / [r2](Bundle-mtl-patient-information-r2.html) · [Implant card record](Bundle-mtl-implant-card-record.html) · [Manufacturer master data](Bundle-mtl-manufacturer-master-data.html)

### UC2 - A low-complexity device (planned)

A simple, non-implantable device, to check the common elements and levels 1 and 2 against a low-complexity case. A first, generic example is the [eIFU for a single-use syringe](Bundle-Bundle-eifu-examplex-syringe.html); a mock-up from a real device portfolio is planned.

### Further use cases

* **Retrieve the current eIFU from a UDI** - a clinician scans the UDI; the system finds the DeviceDefinition by `udiDeviceIdentifier.deviceIdentifier` and retrieves the current IFU in the user's language.
* **Publish a revision** - a new labeling version keeps the same `Composition.identifier`, increments `version` and `relatesTo` the version it replaces; systems compare sections by `section.code`.
* **Surface safety-critical content** - contraindications, warnings, MRI safety and reprocessing sections shown at the point of use.
* **Regulatory review** - labeling submitted as data for section-level review and comparison with the approved version.
