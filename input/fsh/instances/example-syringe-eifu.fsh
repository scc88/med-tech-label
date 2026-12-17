// =====================================================================
// Example: eIFU for a FICTIONAL sterile single-use syringe.
// Manufacturer, device, identifiers and text are invented for illustration.
// GTINs use the GS1 example company prefix 0614141.
// =====================================================================

Instance: Bundle-eifu-examplex-syringe
InstanceOf: BundleDeviceELabel
Title: "Example eIFU - Examplex SafeFlow 5 mL Syringe"
Description: "Electronic Instructions for Use for a fictional sterile, single-use hypodermic syringe with needle."
Usage: #example
* identifier.system = "http://example.org/examplex/labeling-documents"
* identifier.value = "IFU-SF5-EN-rev03"
* type = #document
* timestamp = "2026-12-01T09:00:00Z"
* entry[composition].fullUrl = "urn:uuid:ffa4ee47-088d-4146-8405-64012170d3a2"
* entry[composition].resource = ffa4ee47-088d-4146-8405-64012170d3a2
* entry[deviceDefinition].fullUrl = "urn:uuid:50b2381e-74e6-45f7-b0dd-02e7afa15b4e"
* entry[deviceDefinition].resource = 50b2381e-74e6-45f7-b0dd-02e7afa15b4e
* entry[organization].fullUrl = "urn:uuid:99e10169-cdf8-469c-bed8-2e49ac64b8ae"
* entry[organization].resource = 99e10169-cdf8-469c-bed8-2e49ac64b8ae


Instance: 99e10169-cdf8-469c-bed8-2e49ac64b8ae
InstanceOf: OrganizationELabel
Title: "Examplex Medical Devices Ltd (fictional manufacturer)"
Usage: #inline
* identifier.system = "http://example.org/srn"
* identifier.value = "XX-MF-000000000"
* name = "Examplex Medical Devices Ltd"
* contact.address.line = "1 Example Way"
* contact.address.city = "Exampletown"
* contact.address.country = "XX"
* contact.telecom.system = #url
* contact.telecom.value = "https://example.org/examplex/eifu"


Instance: 50b2381e-74e6-45f7-b0dd-02e7afa15b4e
InstanceOf: DeviceDefinitionELabel
Title: "Examplex SafeFlow 5 mL sterile syringe with needle"
Usage: #inline
* udiDeviceIdentifier[0].deviceIdentifier = "00614141000012"
* udiDeviceIdentifier[0].issuer = $gs1-di
* udiDeviceIdentifier[0].jurisdiction = $eu-udi
* udiDeviceIdentifier[0].marketDistribution.marketPeriod.start = "2025-01-01"
* udiDeviceIdentifier[0].marketDistribution.subJurisdiction = $eu-udi
* manufacturer = Reference(urn:uuid:99e10169-cdf8-469c-bed8-2e49ac64b8ae)
* deviceName[0].name = "SafeFlow 5 mL"
* deviceName[0].type = http://hl7.org/fhir/device-nametype#registered-name
* deviceName[1].name = "Sterile hypodermic syringe 5 mL with 23G x 1 in needle"
* deviceName[1].type = http://hl7.org/fhir/device-nametype#user-friendly-name
* modelNumber = "SF-5-23G"
* partNumber = "REF 50523"
* classification.type = $risk-class#eu-mdr-IIa "EU MDR Class IIa"
* languageCode = $bcp47#en "English"
* safety.text = "Latex free. DEHP free."
* shelfLifeStorage.periodDuration = 5 'a' "years"
* shelfLifeStorage.specialPrecautionsForStorage.text = "Store at 5-30 °C. Keep away from sunlight. Keep dry."
* packaging.type.text = "Box of 100 individually blister-packed units"
* packaging.count = 100
* packaging.udiDeviceIdentifier.deviceIdentifier = "10614141000019"
* packaging.udiDeviceIdentifier.issuer = $gs1-di
* packaging.udiDeviceIdentifier.jurisdiction = $eu-udi
* guideline.intendedUse = "Injection of fluids into, or withdrawal of fluids from, the body by healthcare professionals."
* guideline.contraindication.text = "None known."
* guideline.warning[0].text = "For single use only. Do not resterilize or reuse."
* guideline.warning[1].text = "Do not use if the packaging is damaged or opened."


Instance: ffa4ee47-088d-4146-8405-64012170d3a2
InstanceOf: CompositionDeviceELabel
Title: "Instructions for Use - SafeFlow 5 mL"
Usage: #inline
* identifier.system = "http://example.org/examplex/labeling-documents"
* identifier.value = "IFU-SF5"
* version = "3"
* status = #final
* type = $doc-type#ifu "Instructions for Use"
* subject = Reference(urn:uuid:50b2381e-74e6-45f7-b0dd-02e7afa15b4e)
* date = "2026-12-01"
* author = Reference(urn:uuid:99e10169-cdf8-469c-bed8-2e49ac64b8ae)
* title = "SafeFlow 5 mL Sterile Single-Use Syringe - Instructions for Use"
* language = #en
* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>SafeFlow 5 mL Sterile Single-Use Syringe - Instructions for Use (rev. 3, 2026-12-01)</p></div>"

* section[0].title = "Device identification"
* section[0].code = $section#device-identification
* section[0].text.status = #additional
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>SafeFlow 5 mL sterile hypodermic syringe with 23G x 1 in needle. REF 50523. UDI-DI (01)00614141000012.</p></div>"
* section[0].entry = Reference(urn:uuid:50b2381e-74e6-45f7-b0dd-02e7afa15b4e)

* section[1].title = "Intended purpose"
* section[1].code = $section#intended-purpose
* section[1].text.status = #additional
* section[1].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>For the injection of fluids into, or withdrawal of fluids from, the body. For use by healthcare professionals only.</p></div>"

* section[2].title = "Contraindications"
* section[2].code = $section#contraindications
* section[2].text.status = #additional
* section[2].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>None known.</p></div>"

* section[3].title = "Warnings and precautions"
* section[3].code = $section#warnings-precautions
* section[3].text.status = #additional
* section[3].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><ul><li>For single use only. Reuse may cause infection or cross-contamination.</li><li>Do not use if the packaging is damaged or opened, or after the expiry date.</li><li>Do not recap the needle after use.</li></ul></div>"

* section[4].title = "Directions for use"
* section[4].code = $section#directions-for-use
* section[4].text.status = #additional
* section[4].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><ol><li>Inspect the blister pack; peel open at the arrow.</li><li>Remove the needle cap by pulling straight off.</li><li>Draw up the prescribed volume and expel air.</li><li>Administer according to clinical protocol.</li><li>Activate the safety shield immediately after withdrawal.</li></ol></div>"

* section[5].title = "Sterility and reuse"
* section[5].code = $section#reprocessing
* section[5].text.status = #additional
* section[5].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Sterilized using ethylene oxide. Sterile unless packaging is opened or damaged. Do not resterilize.</p></div>"

* section[6].title = "Storage"
* section[6].code = $section#storage-handling
* section[6].text.status = #additional
* section[6].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Store at 5-30 °C, away from sunlight, in a dry place. Shelf life: 5 years.</p></div>"

* section[7].title = "Disposal"
* section[7].code = $section#disposal
* section[7].text.status = #additional
* section[7].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Dispose of immediately after use in an approved sharps container in accordance with local regulations.</p></div>"

* section[8].title = "Explanation of symbols"
* section[8].code = $section#symbols
* section[8].text.status = #additional
* section[8].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><table><tr><th>Symbol</th><th>Meaning</th></tr><tr><td>REF</td><td>Catalogue number</td></tr><tr><td>LOT</td><td>Batch code</td></tr><tr><td>STERILE EO</td><td>Sterilized using ethylene oxide</td></tr><tr><td>(2) crossed out</td><td>Do not re-use</td></tr></table></div>"

* section[9].title = "Incident reporting"
* section[9].code = $section#incident-reporting
* section[9].text.status = #additional
* section[9].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Report any serious incident to the manufacturer and to the competent authority of the country in which the user and/or patient is established.</p></div>"

* section[10].title = "Document information"
* section[10].code = $section#document-information
* section[10].text.status = #additional
* section[10].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>IFU-SF5 revision 3. Date of issue: 2026-12-01.</p></div>"
