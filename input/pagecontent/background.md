### Purpose of structured device labeling

Medical device labeling is largely published as PDF documents, often in many languages
and revisions. Regulators increasingly accept or require electronic delivery of instructions for
use, which in practice is usually a PDF on a website. A structured representation allows:

* retrieval of the current IFU from a device's UDI
* reuse of content across label, IFU and patient information
* change tracking between revisions at section level
* display of safety-critical content (contraindications, warnings, MRI safety, reprocessing) in clinical systems
* consistent translation management

### Regulatory context

This IG is jurisdiction-neutral, but its section list and document types are informed by:

| Source | Relevance |
|---|---|
| EU MDR (Regulation (EU) 2017/745), Annex I Chapter III section 23 | General content requirements for label and IFU |
| EU IVDR (Regulation (EU) 2017/746), Annex I Chapter III section 20 | Equivalent requirements for IVDs |
| Commission Implementing Regulation (EU) 2021/2226, as amended by (EU) 2025/1234 | Conditions for providing IFU in electronic form (eIFU) |
| EU MDR Articles 18 and 32; MDCG 2019-8 | Implant card, information for the patient, and Summary of Safety and Clinical Performance |
| US 21 CFR Part 801 | US device labeling requirements |
| IMDRF Principles of Labelling for Medical Devices and IVD Medical Devices | Harmonized labeling principles |
| ISO 20417 | Information to be supplied by the manufacturer |
| ISO 15223-1 | Symbols used with medical device labels |
{:.grid}

The EU amendment adopted in June 2025 broadened eIFU eligibility from a closed list of device types to
all medical devices and accessories intended for professional users.

### The MedTechLabel framework

The MedTechLabel project (an Innovative Health Initiative public-private partnership, 2026-2029) is specifying a consensus-based digital labeling framework for all MD and IVD types and classes: a master matrix of information elements derived from regulatory, standards and user requirements, connected to the EMDN categories and groups, from which device-type templates and structured data entry forms are generated. This IG shows one way to carry that framework in HL7 FHIR R5, in three levels (document, structured data, links between the two):

* a master list of regulatory information elements for all device types, in a [code system](CodeSystem-labeling-information-element.html) with applicability rules - the **common** information elements in this IG;
* a common document-level structure and coded IFU and SSCP sections, with narrative kept as text - **level 1** here;
* the device data behind the labeling - **level 2** here, with **level 3** linking phrases in the text to individual fields;
* **demonstrators** - value-added, device-specific depth for selected use cases, starting with the implant card.

This IG is an independent draft prepared to support that work; it is not a MedTechLabel deliverable.
