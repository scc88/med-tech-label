### Building a device eLabel

1. **Create the Organization** for the manufacturer (and any authorised representative or importer),
   conforming to [Organization - Device eLabel](StructureDefinition-Organization-device-elabel.html).
   Include identifiers such as the EU Single Registration Number (SRN).
2. **Create the DeviceDefinition** conforming to
   [DeviceDefinition - Device eLabel](StructureDefinition-DeviceDefinition-device-elabel.html):
   * at least one identifier - preferably the UDI-DI in `udiDeviceIdentifier` with its issuing agency
     (`issuer`, e.g. GS1) and `jurisdiction`
   * `manufacturer` referencing the Organization
   * `deviceName` (registered / trade name and a user-friendly name)
   * `classification` for the regulatory risk class
   * packaging levels with their own UDI-DIs where applicable
3. **Create the Composition** conforming to
   [Composition - Device eLabel](StructureDefinition-Composition-device-elabel.html):
   * `type` from the labeling document type value set
   * `subject` referencing the DeviceDefinition(s)
   * `language`, `date`, `version`, `title`
   * one `section` per labeling heading, each with `code`, `title` and XHTML `text`
4. **Assemble the Bundle** conforming to
   [Bundle - Device eLabel](StructureDefinition-Bundle-device-elabel.html): `type = document`,
   a persistent `identifier`, a `timestamp`, the Composition as the first entry, and every referenced
   resource as a further entry with a `fullUrl` (e.g. `urn:uuid:...`).

### Example

The [SafeFlow 5 mL syringe eIFU](Bundle-Bundle-eifu-examplex-syringe.html) shows a complete document
for a fictional device.
