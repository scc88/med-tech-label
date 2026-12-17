### Why structured device labeling?

Medical device labeling is today largely published as PDF documents, often in dozens of languages
and many revisions. Regulators increasingly accept or require electronic delivery of instructions for
use, but "electronic" usually still means a PDF on a website. A structured representation allows:

* the correct, current IFU to be retrieved by scanning a device's UDI
* content to be reused across label, IFU and patient information without re-keying
* change tracking between revisions at section level
* safety-critical content (contraindications, warnings, MRI safety, reprocessing) to be surfaced in clinical systems
* consistent translation management

### Regulatory context

This IG is jurisdiction-neutral, but its section list and document types are informed by:

| Source | Relevance |
|---|---|
| EU MDR (Regulation (EU) 2017/745), Annex I Chapter III section 23 | General content requirements for label and IFU |
| EU IVDR (Regulation (EU) 2017/746), Annex I Chapter III section 20 | Equivalent requirements for IVDs |
| Commission Implementing Regulation (EU) 2021/2226, as amended by (EU) 2025/1234 | Conditions for providing IFU in electronic form (eIFU) |
| EU MDR Articles 18 and 32 | Implant card and Summary of Safety and Clinical Performance |
| US 21 CFR Part 801 | US device labeling requirements |
| IMDRF Principles of Labelling for Medical Devices and IVD Medical Devices | Harmonized labeling principles |
| ISO 20417 | Information to be supplied by the manufacturer |
| ISO 15223-1 | Symbols used with medical device labels |
{:.grid}

The EU amendment adopted in June 2025 broadened eIFU eligibility from a closed list of device types to
all medical devices and accessories intended for professional users, which makes a common structured
format more pressing.

### Relationship to ePI

| Aspect | ePI (medicinal products) | Device eLabeling (this IG) |
|---|---|---|
| Document container | `Bundle` (document) + `Composition` | Same |
| Product resource | `MedicinalProductDefinition` | `DeviceDefinition` |
| Product identifier | MPID / PhPID, IDMP | UDI-DI, Basic UDI-DI, GMDN / EMDN |
| Organization | Marketing authorization holder | Manufacturer, authorised representative, importer |
| Document types | SmPC, PIL, carton label | Label, IFU, patient information, implant card, SSCP |
{:.grid}
