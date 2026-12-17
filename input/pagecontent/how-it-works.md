<style>
.hiw{--navy:#0a4f6e;--ink:#111827;--muted:#6b7280;--line:#e5e7eb;--soft:#f9fafb;}
.hiw p{line-height:1.65;}
.hiw .lead{font-size:.95em;color:#374151;max-width:780px;}
.hiw .sec{font-size:1.35em;font-weight:800;color:var(--ink);margin:40px 0 10px;}
.hiw .sub{font-size:.92em;color:var(--muted);margin:0 0 18px;max-width:780px;}
.hiw hr{border:none;border-top:1px solid var(--line);margin:36px 0 0;}
.hiw .anno{display:flex;gap:36px;align-items:flex-start;margin:20px 0 8px;flex-wrap:wrap;}
.hiw .doc{flex:1;min-width:300px;max-width:540px;background:#fff;border:1px solid var(--line);border-radius:14px;padding:20px;box-shadow:0 4px 16px rgba(0,0,0,.07);font-size:.86em;}
.hiw .doc .cap2{font-size:.75em;font-weight:800;letter-spacing:.08em;color:var(--muted);text-transform:uppercase;margin:0 0 8px;}
.hiw .part{border:2px solid;border-radius:8px;padding:10px 14px;margin-bottom:12px;}
.hiw .part:last-child{margin-bottom:0;}
.hiw .part .k{font-size:.72em;font-weight:800;text-transform:uppercase;letter-spacing:.05em;margin-bottom:4px;}
.hiw .part.a{background:#ecfeff;border-color:#0e7490;} .hiw .part.a .k{color:#0e7490;}
.hiw .part.b{background:#f0fdf4;border-color:#16a34a;} .hiw .part.b .k{color:#16a34a;}
.hiw .part.c{background:#fefce8;border-color:#ca8a04;} .hiw .part.c .k{color:#a16207;}
.hiw .part.d{background:#f8fafc;border-color:#64748b;} .hiw .part.d .k{color:#475569;}
.hiw .part.e{background:#fff7ed;border-color:#ea580c;} .hiw .part.e .k{color:#c2410c;}
.hiw .part.f{background:#f5f3ff;border-color:#7c3aed;} .hiw .part.f .k{color:#7c3aed;}
.hiw .muted{color:var(--muted);}
.hiw .chip{display:inline-block;font-family:monospace;font-size:.78em;font-weight:700;padding:1px 7px;border-radius:4px;background:#fff;border:1px solid #fde68a;color:#a16207;margin-right:6px;}
.hiw .sym{display:inline-block;font-size:.8em;font-weight:700;border:1.5px solid #111;padding:0 4px;margin:2px 4px 2px 0;background:#fff;}
.hiw .mono{font-family:monospace;font-size:.92em;}
.hiw .hw{font-family:"Segoe Script","Bradley Hand",cursive;color:#1d3b8f;}
.hiw .labels{flex:1;min-width:260px;display:flex;flex-direction:column;gap:15px;padding-top:4px;}
.hiw .lab{display:flex;gap:12px;align-items:flex-start;}
.hiw .lab .dot{width:28px;height:28px;border-radius:50%;color:#fff;display:flex;align-items:center;justify-content:center;font-weight:800;font-size:.85em;flex:none;margin-top:2px;}
.hiw .lab .h{font-weight:700;color:var(--ink);margin-bottom:2px;}
.hiw .lab p{font-size:.87em;margin:0;}
.hiw .lab code{font-size:.85em;}
.hiw .more{font-weight:600;font-size:.88em;text-decoration:none;color:var(--navy);}
.hiw .types{display:grid;grid-template-columns:repeat(4,1fr);gap:0;border:1px solid var(--line);border-radius:12px;overflow:hidden;margin:0 0 22px;}
.hiw .types > a{display:block;padding:16px;text-decoration:none;border-right:1px solid var(--line);border-top:4px solid;}
.hiw .types > a:last-child{border-right:none;}
.hiw .types.t5{grid-template-columns:repeat(5,1fr);}
@media (max-width:900px){.hiw .types.t5{grid-template-columns:1fr 1fr;}}
.hiw .types .n{font-size:.7em;font-weight:800;text-transform:uppercase;letter-spacing:.1em;}
.hiw .types .t{font-weight:700;color:var(--ink);margin:2px 0 4px;}
.hiw .types p{font-size:.82em;color:#4b5563;margin:0;line-height:1.5;}
.hiw .fig{text-align:center;margin:0 0 10px;}
.hiw .fig img{max-width:100%;border:1px solid var(--line);border-radius:12px;box-shadow:0 4px 16px rgba(0,0,0,.06);background:#fff;}
.hiw .cap{font-size:.82em;color:var(--muted);font-style:italic;text-align:center;margin:0 0 22px;}
.hiw .grid3{display:grid;grid-template-columns:repeat(3,1fr);gap:14px;margin:0 0 20px;}
.hiw .card{background:var(--soft);border:1px solid var(--line);border-radius:10px;padding:20px;display:flex;flex-direction:column;}
.hiw .card .ic{font-size:1.35em;margin-bottom:8px;}
.hiw .card .t{font-weight:700;color:var(--navy);margin-bottom:6px;}
.hiw .card p{font-size:.87em;color:#4b5563;margin:0 0 10px;flex:1;}
@media (max-width:820px){ .hiw .types{grid-template-columns:1fr 1fr;} .hiw .types > a:nth-child(2){border-right:none;} .hiw .grid3{grid-template-columns:1fr;} }
@media (max-width:520px){ .hiw .types{grid-template-columns:1fr;} .hiw .types > a{border-right:none;} }
</style>

<div class="hiw">

<p class="lead">This page describes the content of a device eLabel, the FHIR resources that represent it at each level, and the lifecycle of a label and an implant from the manufacturer to the patient. Part 1 does not require FHIR knowledge.</p>

<!-- PART 1 -->
<div class="sec" id="anatomy">Part 1: Content of a device label and an implant card</div>
<p class="sub">A device label is a set of information elements, each required by a regulation or a standard. The example is the sterile barrier label of a fictitious shoulder implant and the implant card the hospital completes after surgery.</p>

<div class="anno">
  <div class="doc">
    <div class="cap2">Sterile barrier label · GlobalMed Ultra Implantable</div>
    <div class="part a">
      <div class="k">A · Device identity and UDI-DI</div>
      <strong>GlobalMed® Ultra Implantable™ Humeral Head, CoCr · 46 mm x 17 mm</strong><br/>
      <span class="sym">REF</span>UI-HH-4617 &#160; <span class="sym">UDI</span><span class="mono">(01)01234567891019</span> &#160; <span class="sym">MD</span> CE 1234
    </div>
    <div class="part b">
      <div class="k">B · Manufacturer and economic operators</div>
      GlobalMed, 123 Technology Dr, Somewhere, US 00000 <span class="muted">· EU authorised representative: MedDevFront, Brussels</span>
    </div>
    <div class="part c">
      <div class="k">C · Coded information elements</div>
      <div><span class="chip">L05</span>Catalogue number &#160; <span class="chip">L12</span>Upper temperature limit 45 °C</div>
      <div><span class="chip">L19</span>Contains hazardous substances: cobalt</div>
      <div class="muted" style="font-style:italic;margin-top:4px;">+ every element that applies to this device: 27 on this label</div>
    </div>
    <div class="part d">
      <div class="k">D · Symbols</div>
      <span class="sym">STERILE R</span><span class="sym">⊘ 2</span><span class="sym">MR</span><span class="sym">EC REP</span><span class="sym">i</span> <span class="muted">ISO 15223-1 symbols, each standing for an element</span>
    </div>
    <div class="part e">
      <div class="k">E · Production values (UDI-PI)</div>
      <span class="sym">LOT</span>123456789 &#160; ⌛ 2031-05-26 &#160; <span class="mono">(17)310526(10)123456789</span>
    </div>
    <div class="part f">
      <div class="k">F · Completed by the hospital (implant card)</div>
      <span class="hw">Kari Nordmann</span> · <span class="hw">03.02.2027</span> · <span class="hw">Example University Hospital, Oslo</span> · SN GM0004521
    </div>
  </div>
  <div class="labels">
    <div class="lab"><div class="dot" style="background:#0e7490">A</div><div><div class="h">Identity</div><p>The device model and its <strong>UDI-DI</strong>. Other labeling data refers to this identity, and labeling is retrieved by the scanned UDI. Held in <code>DeviceDefinition</code>.</p></div></div>
    <div class="lab"><div class="dot" style="background:#16a34a">B</div><div><div class="h">Economic operators</div><p>Manufacturer, authorised representative, importer, and the notified body behind the CE mark. <code>Organization</code> and <code>RegulatedAuthorization</code>.</p></div></div>
    <div class="lab"><div class="dot" style="background:#ca8a04">C</div><div><div class="h">Information elements</div><p>Each line on the label is an element from the master list, with its legal source, standard and applicability rule. The same code identifies the element on every label, card and IFU. See <a href="information-elements.html">Information Elements</a>.</p></div></div>
    <div class="lab"><div class="dot" style="background:#64748b">D</div><div><div class="h">Symbols</div><p>A symbol is a rendering of an element, not additional data. The element carries the ISO 15223-1 reference.</p></div></div>
    <div class="lab"><div class="dot" style="background:#ea580c">E</div><div><div class="h">Production values</div><p>Lot, serial number and expiry belong to the produced unit, not the model. They live on <code>Device</code> and are read from the UDI carrier.</p></div></div>
    <div class="lab"><div class="dot" style="background:#7c3aed">F</div><div><div class="h">Hospital-completed fields</div><p>Patient, date and institution are added at implantation and are patient-identifiable. They are held separately from the manufacturer's data. See <a href="implant-card.html">Implant Card</a>.</p></div></div>
  </div>
</div>

<p style="margin:14px 0 0;"><a class="more" href="Bundle-mtl-implant-label.html">See the complete implant label as FHIR →</a> &#160; <a class="more" href="Bundle-mtl-implant-card-record.html">See the completed implant card →</a></p>

<hr/>

<!-- PART 2 -->
<div class="sec" id="pieces">Part 2: FHIR resources by level</div>
<p class="sub">Device eLabeling uses three levels: a document with coded sections, the structured data it is about, and links between the two. A list of information elements, the same for every device, supplies the codes. The demonstrator level is defined per use case, here the implant.</p>

<div class="types t5">
  <a href="information-elements.html" style="border-top-color:#0a7d8c;"><div class="n" style="color:#0a7d8c">Common</div><div class="t">Information elements</div><p>One governed list of what the law and the standards require, with a rule per element saying when it applies.</p></a>
  <a href="structure.html" style="border-top-color:#2563eb;"><div class="n" style="color:#2563eb">Level 1</div><div class="t">Labeling documents</div><p>Label, IFU, information for patients, implant card and SSCP: one Composition each, told apart by type. Headings differ by device; each section is coded with an element.</p></a>
  <a href="device-data.html" style="border-top-color:#7c3aed;"><div class="n" style="color:#7c3aed">Level 2</div><div class="t">Structured data</div><p>Device model (UDI-DI), organizations, certificate, production data (UDI-PI) and device images, in the same Bundle.</p></a>
  <a href="structure.html#links" style="border-top-color:#a21caf;"><div class="n" style="color:#a21caf">Level 3</div><div class="t">Phrase-to-field links</div><p>A phrase or image in the text is linked to the field it states, so text and data can be checked together.</p></a>
  <a href="implant-card.html" style="border-top-color:#ea580c;"><div class="n" style="color:#ea580c">Demonstrator</div><div class="t">Implant use case</div><p>The implanted unit, the patient, the implantation and provenance, referenced by the completed implant card.</p></a>
</div>

<div class="fig"><img src="mtl-how-the-pieces-fit.svg" alt="Layered diagram. Common information elements: a CodeSystem of labeling information elements with applicability criteria, filtered into ValueSets for the label, the implant card and the patient information, and in future per EMDN group. Level 1: one Composition per labeling document, told apart by type (label, instructions for use, patient information, implant card, SSCP), whose sections carry a title, a code from the information elements, narrative text and entries; images in the document are contained Binary resources. Level 2: DeviceDefinition (UDI-DI, names, REF, class, materials, storage, safety, links) with Organization and RegulatedAuthorization, a Device production record, and a DocumentReference with a Binary for the device image, all in the same Bundle; the Composition references them through subject and section entry. Level 3: a span in the section text is linked by the textLink extension to DeviceDefinition.partNumber. Demonstrator depth for implants: Patient, Procedure, implanted Device, DeviceAssociation, Provenance and a DocumentReference to the patient information revision at implantation, referenced by the completed implant card, plus a resolver with a public and a protected layer."/></div>
<p class="cap">The common elements and levels 1 and 2 apply to every device; level 3 where narrative states values held as data; the demonstrator level to the implant use case.</p>

<p style="font-size:.92em;">The <strong>CodeSystem</strong> of information elements is the backbone: every element of a label, an IFU, an implant card or an SSCP is defined there once, with its legal source, its standard, who supplies the value and a rule over a few <strong>applicability criteria</strong> (sterile? implantable? exempt from the implant card?). <strong>ValueSets</strong> select the elements of one artefact, and later of one EMDN group. Each artefact is a <strong>Bundle</strong> of type document whose <strong>Composition</strong> names the device as its subject and codes each section with an element; the approved wording stays in the section narrative, and images that are part of the document are contained <strong>Binary</strong> resources. The values live in <strong>DeviceDefinition</strong> (the model, UDI-DI level), <strong>Organization</strong>, <strong>RegulatedAuthorization</strong> and <strong>Device</strong> (production identifiers), in the same Bundle; a device image is a <strong>DocumentReference</strong> about the DeviceDefinition. The <strong>textLink</strong> extension links phrases in the narrative to these fields. For implants, the hospital adds <strong>Patient</strong>, <strong>Procedure</strong>, the implanted <strong>Device</strong>, a <strong>DeviceAssociation</strong> and <strong>Provenance</strong>, and completes the card as a Composition about the patient that points to the manufacturer's data instead of copying it.</p>

<p style="margin:6px 0 0;"><a class="more" href="buildguide.html">See every resource and its role →</a></p>

<hr/>

<!-- PART 3 -->
<div class="sec" id="lifecycle">Part 3: Lifecycle of a label and an implant</div>
<p class="sub">The same data is used from authoring to the patient view, and after implantation when the labeling is revised.</p>

<div class="fig"><img src="mtl-label-lifecycle.svg" alt="Swimlane diagram with four lanes: Manufacturer, Notified body and EUDAMED, Hospital, and Patient. 1, the manufacturer builds the labeling from the information elements that apply to the device and adds the values once. 2, the notified body reviews the labeling in the technical documentation and issues the certificate behind the CE marking. 3, the manufacturer registers the UDI-DI in EUDAMED and publishes the eIFU and patient information at persistent identifiers. 4, the hospital implants the device, scans the UDI and records the implanted Device, DeviceAssociation, Procedure and Provenance, completing the implant card. 5, the patient uses the card identifier to open My implant: the public device layer plus their own record. 6, the manufacturer revises the labeling, for example new MRI limits, creating a new revision that replaces the old one. 7, the patient sees what changed, while the record keeps the revision that applied at implantation."/></div>
<p class="cap">Step 6 can repeat over the lifetime of the implant. A revision does not require a new implant card.</p>

<div class="grid3">
  <div class="card">
    <div class="ic">🧩</div>
    <div class="t">Authoring and certification</div>
    <p>The applicability criteria of the device select its information elements. The manufacturer enters each value once; the label, the IFU and the card are rendered from that data. The notified body reviews the same content.</p>
    <a class="more" href="information-elements.html">Information elements →</a>
  </div>
  <div class="card">
    <div class="ic">🏥</div>
    <div class="t">Implantation</div>
    <p>The UDI is scanned from the carton in theatre. The hospital records the implanted unit, the patient, the date and the body site, and completes the implant card as a document that references the manufacturer's data.</p>
    <a class="more" href="implant-card.html">Implant card →</a>
  </div>
  <div class="card">
    <div class="ic">🔁</div>
    <div class="t">Revision</div>
    <p>A revision replaces the previous patient information through <code>relatesTo</code>. The persistent identifier resolves to the current revision; the patient's record keeps the revision that applied at implantation.</p>
    <a class="more" href="structure.html#versions">Versions and revisions →</a>
  </div>
</div>

</div>
