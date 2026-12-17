> Draft use cases - to be refined with the project team.

### UC1 - Retrieve the current eIFU from a UDI

A clinician scans the UDI barcode on a device package. The hospital system extracts the UDI-DI,
queries an eLabeling repository for `DeviceDefinition.udiDeviceIdentifier.deviceIdentifier`, and
retrieves the current `Bundle` in the user's language.

### UC2 - Publish a new IFU revision

A manufacturer issues a new IFU revision. The new document `Bundle` keeps the same
`Composition.identifier` and increments `Composition.version`; repositories and downstream systems
can compare sections by `section.code` to highlight what changed.

### UC3 - Surface safety-critical content in clinical systems

A hospital system reads coded sections (contraindications, warnings and precautions, MRI safety,
reprocessing) and displays them at the point of use - for example in the operating theatre or the
sterile services department.

### UC4 - Regulatory submission and review

A manufacturer submits labeling to a regulator or notified body in structured form, allowing
section-level review and comparison against the previous approved version.

### UC5 - Multi-language labeling

A manufacturer maintains one source IFU and produces translations. Each language is a separate
document `Bundle` with the same section structure and `Composition.language` set accordingly.

### Actors

| Actor | Description |
|---|---|
| Manufacturer | Authors and publishes labeling |
| eLabeling repository | Hosts and serves current and historical labeling documents |
| Healthcare provider system | Retrieves and displays labeling at the point of use |
| Regulator / notified body | Reviews labeling |
{:.grid}
