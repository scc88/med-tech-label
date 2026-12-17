<style>
.ie-table td, .ie-table th { font-size: 12.5px; vertical-align: top; }
.ie-table code { font-size: 11.5px; white-space: normal; }
.fit { display: inline-block; font-size: 10.5px; font-weight: 700; padding: 0 6px; border-radius: 8px; }
.fit-direct { background: #e8f7ec; color: #248a3d; }
.fit-property { background: #fff3e0; color: #b25000; }
.fit-extension { background: #efeffd; color: #5e5ce6; }
</style>

An **information element** is one piece of labeling information that a regulation, a standard or a user need requires: the catalogue number, the use-by date, the MR Conditional symbol, the patient's name on the implant card, the material composition in the patient information. Elements are defined **once**, in the [Labeling Information Element](CodeSystem-labeling-information-element.html) code system, and reused on every label, card and document of every device.

The list is **common**: it is the same for every device. Two things change from device to device: which elements apply (set by the [applicability criteria](#applicability)) and the values. The list is used at each level of a labeling document:

* **Level 1** - the element code is the `section.code` of the section that states it, whatever heading the manufacturer uses.
* **Level 2** - the `fhir-location` property says which resource element holds the value.
* **Level 3** - a `textLink` from the phrase in the narrative points to that element.

Devices have no shared document template, so the common codes are the required pieces of information rather than section headings.

### What each element carries

Each element is a concept in the code system, with these properties:

<table class="grid">
<thead><tr><th>Property</th><th>Meaning</th><th>Example (L19)</th></tr></thead>
<tbody>
<tr><td><code>artefact</code></td><td>Label, implant card or patient information (IFU and SSCP to follow)</td><td>label</td></tr>
<tr><td><code>regulatory-source</code></td><td>Legal source: regulation, article, Annex paragraph</td><td>Annex I 23.2(f); 10.4.5</td></tr>
<tr><td><code>standard</code></td><td>Standard and clause</td><td>ISO 20417 6.1.3 f; ISO 15223-1 5.4.10</td></tr>
<tr><td><code>owner</code></td><td>Who supplies the value: <code>manufacturer</code> (UDI-DI level), <code>production</code> (UDI-PI level) or <code>hcp</code> (healthcare provider)</td><td>manufacturer</td></tr>
<tr><td><code>applies-when</code></td><td>Rule over the <a href="CodeSystem-applicability-criterion.html">applicability criteria</a></td><td><code>cmr</code></td></tr>
<tr><td><code>fhir-location</code></td><td>Where the value lives in FHIR R5</td><td><code>DeviceDefinition.material + extension[substanceHazard]</code></td></tr>
<tr><td><code>fhir-fit</code></td><td>How well R5 covers it: <code>direct</code> element, generic <code>property</code>, or an <code>extension</code> defined in this IG</td><td>extension</td></tr>
<tr><td><code>symbol</code></td><td><a href="CodeSystem-iso15223-symbol.html">ISO 15223-1</a> clause, if shown as a symbol</td><td>5.4.10</td></tr>
</tbody>
</table>

### Applicability

The `applies-when` rule is a simple expression over yes/no criteria: `always`, `sterile`, `implantable and not art18exempt`, `implantable and not art18exempt and cmr`. The answers for a device select its elements, which form the template for that device type.

For the humeral head of the first use case all 50 elements apply. For a bone screw, which MDR Art. 18(3) exempts from the implant card, the 23 implant card and patient information elements fall away, as does the hazardous-substance element if the screw contains no CMR substance. In the MedTechLabel framework the same selection is intended to be keyed on the EMDN group of the device; the criteria here make the rule explicit until that mapping exists.

The [label](ValueSet-label-information-element.html), [implant card](ValueSet-implant-card-information-element.html) and [patient information](ValueSet-patient-information-element.html) value sets select the elements of each artefact, and bind the section codes of the corresponding Composition profiles.

### How elements are used in documents

Each section of a labeling Composition is coded with its element:

```json
{
  "title": "EU authorised representative and address",
  "code": { "coding": [ { "system": "http://hl7.org/fhir/uv/med-tech-label/CodeSystem/labeling-information-element",
                          "code": "L18" } ] },
  "text": { "status": "generated", "div": "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>MedDevFront, Somewhere Europe, 9070 A1 Brussels</p></div>" },
  "entry": [ { "reference": "Organization/meddevfront" } ]
}
```

The narrative is what is printed or shown; `entry` points to the data it comes from. The same element code identifies the same information on every label, in any language.

### The elements of the first use case

The table is generated from the code system. Owner and rule in the fifth column; the coloured tag shows how well FHIR R5 covers the element.

{% include information-elements-table.xhtml %}

### Next

* Add the IFU content items (MDR Annex I 23.4) and the SSCP items (Art. 32) to the master list. Until then IFU sections use the [Medical Device Labeling Section](CodeSystem-device-labeling-section.html) codes.
* Map applicability to EMDN groups.
* Align element definitions with the MedTechLabel master matrix as it matures.
