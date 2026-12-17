### Code systems defined in this IG

<table class="grid">
<thead><tr><th>Code system</th><th>Used for</th></tr></thead>
<tbody>
<tr><td><a href="CodeSystem-labeling-information-element.html">Labeling Information Element</a></td><td>The master list of information elements; <code>section.code</code> of label, implant card and patient information documents</td></tr>
<tr><td><a href="CodeSystem-applicability-criterion.html">Applicability Criterion</a></td><td>The yes/no questions behind each element's <code>applies-when</code> rule</td></tr>
<tr><td><a href="CodeSystem-device-labeling-document-type.html">Medical Device Labeling Document Type</a></td><td><code>Composition.type</code></td></tr>
<tr><td><a href="CodeSystem-device-labeling-section.html">Medical Device Labeling Section</a></td><td><code>section.code</code> of the IFU (until IFU items join the information elements)</td></tr>
<tr><td><a href="CodeSystem-iso15223-symbol.html">ISO 15223-1 Symbol Reference</a></td><td>Symbols in <code>DeviceDefinition.safety</code>, <code>packaging.type</code>, <code>shelfLifeStorage</code></td></tr>
<tr><td><a href="CodeSystem-device-property-type.html">Device Property Type</a></td><td><code>DeviceDefinition.property.type</code></td></tr>
<tr><td><a href="CodeSystem-substance-hazard-class.html">Substance Hazard Class</a></td><td>The Substance Hazard extension</td></tr>
<tr><td><a href="CodeSystem-device-regulatory-class.html">Medical Device Regulatory Risk Class</a></td><td><code>DeviceDefinition.classification.type</code></td></tr>
</tbody>
</table>

All are **draft**. The intent is to replace or map them to external terminologies where suitable ones exist.

### External terminologies under consideration

<table class="grid">
<thead><tr><th>Terminology</th><th>Possible use</th><th>Note</th></tr></thead>
<tbody>
<tr><td>EMDN (European Medical Device Nomenclature)</td><td>Device type; key for applicability</td><td>Needs a registered FHIR system URI</td></tr>
<tr><td>GMDN</td><td>Device type</td><td>Licensed</td></tr>
<tr><td>ISO 15223-1</td><td>Symbols</td><td>Clause numbers used as placeholder codes</td></tr>
<tr><td>GS1 Application Identifiers</td><td>UDI carrier parsing</td><td></td></tr>
<tr><td>SNOMED CT</td><td>Contraindications, indications, procedures, body sites</td><td></td></tr>
<tr><td>BCP 47</td><td>Language</td><td></td></tr>
</tbody>
</table>
