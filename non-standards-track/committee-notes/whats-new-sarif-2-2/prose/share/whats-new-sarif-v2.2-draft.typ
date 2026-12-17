
// Passthrough conf: this template owns all layout; pandoc keyword args are accepted
// but ignored — the positional arg (doc body) is what we use.
#let conf(..args) = args.pos().first()


// ── Shared OASIS brand (typography, code, headings, tables, …) ────────────────

#import "../etc/oasis.typ": oasis-setup

// ── Page layout (per committee note) ──────────────────────────────────────────

#set page(
  paper: "a4",
  margin: (top: 2cm, bottom: 2cm, left: 1cm, right: 1cm),
  header: align(center, text(size: 10pt)[Non-Standards Track Work Product]),
  footer: context grid(
    inset: (top: 0.4em),
    stroke: (top: 0.5pt),
    columns: (1fr, 2fr, 1fr),
    align: (left + horizon, center + horizon, right + horizon),
    text(size: 8pt)[whats-new-sarif-v2.2-cnd01],
    text(size: 8pt)[Copyright © OASIS Open 2026. All Rights Reserved.],
    text(size: 8pt)[16 December 2026 — Page #counter(page).display()
      of #counter(page).final().first()],
  ),
)

// Language (font and base size come from oasis-setup)
#set text(lang: "en")

// ── Apply OASIS brand + pandoc passthrough ────────────────────────────────────

#show: oasis-setup
#show: doc => conf(
  sectionnumbering: none,
  pagenumbering: none,
  cols: 1,
  doc,
)

#set heading(numbering: (..nums) => {
  let n = nums.pos()
  let base = numbering("1.1", ..n)
  if n.len() == 1 { base + "." } else { base }
})
#show raw: set text(size: 0.85em)
#box(image("images/OASISLogo-v3.0.png"))

#heading(level: 1, outlined: false, numbering: none)[What's New in SARIF
Version 2.2]
<what-s-new-in-sarif-version-2-2>
#heading(level: 2, outlined: false, numbering: none)[Committee Note
Draft 01]
<committee-note-draft-01>
#heading(level: 2, outlined: false, numbering: none)[16 December 2026]
<16-december-2026>
#heading(level: 4, outlined: false, numbering: none)[This stage]
<this-stage>
#link("https://docs.oasis-open.org/sarif/whats-new-sarif/v2.2/cnd01/whats-new-sarif-v2.2-cnd01.md")
(Authoritative) \
#link("https://docs.oasis-open.org/sarif/whats-new-sarif/v2.2/cnd01/whats-new-sarif-v2.2-cnd01.html")
\
#link("https://docs.oasis-open.org/sarif/whats-new-sarif/v2.2/cnd01/whats-new-sarif-v2.2-cnd01.pdf")

#heading(level: 4, outlined: false, numbering: none)[Previous stage]
<previous-stage>
N/A

#heading(level: 4, outlined: false, numbering: none)[Latest stage]
<latest-stage>
#link("https://docs.oasis-open.org/sarif/whats-new-sarif/v2.2/whats-new-sarif-v2.2.md")
(Authoritative) \
#link("https://docs.oasis-open.org/sarif/whats-new-sarif/v2.2/whats-new-sarif-v2.2.html")
\
#link("https://docs.oasis-open.org/sarif/whats-new-sarif/v2.2/whats-new-sarif-v2.2.pdf")

#heading(level: 4, outlined: false, numbering: none)[Technical
Committee]
<technical-committee>
#link("https://www.oasis-open.org/committees/sarif/")[OASIS Static Analysis Results Interchange Format (SARIF) TC]

#heading(level: 4, outlined: false, numbering: none)[Chairs]
<chairs>
Aditya Sharad (adityasharad\@github.com), Microsoft Corporation \ Stefan
Hagen (stefan\@hagen.link),
#link("https://stefan-hagen.website/")[Individual]

#heading(level: 4, outlined: false, numbering: none)[Editor]
<editor>
Stefan Hagen (stefan\@hagen.link),
#link("https://stefan-hagen.website/")[Individual]

#heading(level: 4, outlined: false, numbering: none)[Related work]
<related-work>
This document is related to:

- #emph[Static Analysis Results Interchange Format (SARIF) Version 2.1.0
  Plus Errata 01]. Edited by Michael C. Fanning and Laurence J. Golding.
  28 August 2023. OASIS Standard incorporating Approved Errata.
  #link("https://docs.oasis-open.org/sarif/sarif/v2.1.0/errata01/os/sarif-v2.1.0-errata01-os-complete.html").
  Latest stage:
  #link("https://docs.oasis-open.org/sarif/sarif/v2.1.0/sarif-v2.1.0.html").
- #emph[Static Analysis Results Interchange Format (SARIF) Version 2.2].
  Edited by Michael Fanning and Stefan Hagen. 09 October 2026. OASIS
  Committee Specification Draft 01.
  #link("https://docs.oasis-open.org/sarif/sarif/v2.2/csd01/sarif-v2.2-csd01.html").
  Latest stage:
  #link("https://docs.oasis-open.org/sarif/sarif/v2.2/sarif-v2.2.html").

#heading(level: 4, outlined: false, numbering: none)[Abstract]
<abstract>
This document describes the changes between #emph[Static Analysis
Results Interchange Format (SARIF) Version 2.1.0 Plus Errata 01] and
#emph[Static Analysis Results Interchange Format (SARIF) Version 2.2]:
new properties and values, clarified rules, the schemas, the new section
on safety, security, and data protection, and the structure of the
specification. It gives an overview for readers who know SARIF 2.1.0,
guidance for producers and consumers, and tables that compare the
schemas element by element and the prose section by section.

#heading(level: 4, outlined: false, numbering: none)[Status]
<status>
This is a Non-Standards Track Work Product. The patent provisions of the
OASIS IPR Policy do not apply.

This document was last revised or approved by the OASIS Static Analysis
Results Interchange Format (SARIF) TC on the above date. The level of
approval is also listed above. Check the "Latest stage" location noted
above for possible later revisions of this document. Any other numbered
Versions and other technical work produced by the Technical Committee
(TC) are listed at
#link("https://www.oasis-open.org/committees/tc_home.php?wg_abbrev=sarif#technical").

TC members should send comments on this document to the TC's email list.
Others should send comments to the TC's public comment list, after
subscribing to it by following the instructions at the "Send A Comment"
button on the TC's web page at
#link("https://www.oasis-open.org/committees/sarif/").

#heading(level: 4, outlined: false, numbering: none)[Citation format]
<citation-format>
When referencing this document the following citation format should be
used:

#strong[\[What's-New-SARIF-v2.2\]]

#emph[What's New in SARIF Version 2.2]. Edited by Stefan Hagen. 16
December 2026. OASIS Committee Note Draft 01.
#link("https://docs.oasis-open.org/sarif/whats-new-sarif/v2.2/cnd01/whats-new-sarif-v2.2-cnd01.html").
Latest stage:
#link("https://docs.oasis-open.org/sarif/whats-new-sarif/v2.2/whats-new-sarif-v2.2.html").

#heading(level: 2, outlined: false, numbering: none)[Notices]
<notices>
Copyright © OASIS Open 2026. All Rights Reserved.

All capitalized terms in the following text have the meanings assigned
to them in the OASIS Intellectual Property Rights Policy (the "OASIS IPR
Policy"). The full
#link("https://www.oasis-open.org/policies-guidelines/ipr/")[Policy] may
be found at the OASIS website.

This document and translations of it may be copied and furnished to
others, and derivative works that comment on or otherwise explain it or
assist in its implementation may be prepared, copied, published, and
distributed, in whole or in part, without restriction of any kind,
provided that the above copyright notice and this section are included
on all such copies and derivative works. However, this document itself
may not be modified in any way, including by removing the copyright
notice or references to OASIS, except as needed for the purpose of
developing any document or deliverable produced by an OASIS Technical
Committee (in which case the rules applicable to copyrights, as set
forth in the OASIS IPR Policy, must be followed) or as required to
translate it into languages other than English.

The limited permissions granted above are perpetual and will not be
revoked by OASIS or its successors or assigns.

This document and the information contained herein is provided on an "AS
IS" basis and OASIS DISCLAIMS ALL WARRANTIES, EXPRESS OR IMPLIED,
INCLUDING BUT NOT LIMITED TO ANY WARRANTY THAT THE USE OF THE
INFORMATION HEREIN WILL NOT INFRINGE ANY OWNERSHIP RIGHTS OR ANY IMPLIED
WARRANTIES OF MERCHANTABILITY OR FITNESS FOR A PARTICULAR PURPOSE.

The name "OASIS" is a trademark of
#link("https://www.oasis-open.org/")[OASIS], the owner and developer of
this document, and should be used only to refer to the organization and
its official outputs. OASIS welcomes reference to, and implementation
and use of, documents, while reserving the right to enforce its marks
against misleading uses. Please see
#link("https://www.oasis-open.org/policies-guidelines/trademark/") for
above guidance.

#pagebreak(weak: true)
// set channels.typst.toc-dots: true in nide.yaml to add dot leaders
#show outline.entry: set outline.entry(fill: none)
#outline(title: "Table of Contents", depth: 2)
#pagebreak(weak: true)
= Introduction
<introduction>
\(This Committee Note is non-normative. Where it describes a
requirement, the SARIF specification it cites is authoritative.)

== Scope
<scope>
This Committee Note compares two stages of the Static Analysis Results
Interchange Format:

- SARIF 2.1.0 Plus Errata 01, an OASIS Standard incorporating Approved
  Errata \[#link(<SARIF-v2.1.0>)[SARIF-v2.1.0]\], and
- SARIF 2.2 as approved as Committee Specification Draft 01
  \[#link(<SARIF-v2.2>)[SARIF-v2.2]\].

It helps readers who know SARIF 2.1.0 to find what is new and what
changed in SARIF 2.2, and it points to the sections of SARIF 2.2 that
state the details. The SARIF 2.2 specification is self-contained: this
note does not add or change requirements.

SARIF 2.2 lists its changes in its section 4.2 "Changes From the
Previous Version (2.1)". This note builds on that list and adds what a
comparison of the schemas and of the prose found beyond it.

Section #link(<overview>)[2] summarizes the changes. Sections
#link(<file-format-changes>)[3] to #link(<conformance-changes>)[7]
describe them by part of the specification. Section
#link(<migration>)[8] gives guidance for producers and consumers.
#link(<change-tables>)[Appendix D] lists the changes of the schemas
element by element and of the prose section by section.

#quote(block: true)[
Editor's note: SARIF 2.2 will see further stages before it becomes an
OASIS Standard. This note follows the stage it names in
\[#link(<SARIF-v2.2>)[SARIF-v2.2]\]; the tables of appendix D are
derived from that stage and are re-derived for a later one.
]

== Method
<method>
SARIF 2.1.0 was edited as a word-processor document, SARIF 2.2 is
maintained as Markdown sources. Their version histories do not line up,
so this note compares the published documents:

- the complete HTML of SARIF 2.1.0 Plus Errata 01 with the
  GitHub-flavored Markdown rendering of SARIF 2.2 CSD01, and
- the JSON schemas of both stages.

Sections are matched by their titles within their chapter, and by their
text where a section was retitled or moved. For each pair of sections
the comparison counts the words that changed, after section numbers,
markup, citation brackets, typographic quotes, and example numbering are
set aside. The share of changed words weighs a change: a high share
points to new content, a low share to wording, though a short rule can
change the meaning of a section with few words. Schema elements are
compared by path; #link(<change-tables>)[Appendix D] describes the rules
of both comparisons. The CSAF TC uses the same method in
\[#link(label("What's-New-CSAF-v2.1"))[What's-New-CSAF-v2.1]\].

== Terminology
<terminology>
This Committee Note uses the terms of
\[#link(<SARIF-v2.2>)[SARIF-v2.2]\]. The following additional terms are
used in this document:

/ Element: A property of a JSON schema, named by its path, for example
    `$.runs`. A definition is named by `$['$defs']` followed by its
    name, for example `$['$defs'].result`.
/ Share of changed words: The number of words that differ between the
    SARIF 2.1.0 and the SARIF 2.2 text of a section, divided by the
    number of words of the longer of the two.

#pagebreak(weak: true)
= Overview
<overview>
SARIF 2.2 keeps the object model of SARIF 2.1.0: every object, property,
and value of SARIF 2.1.0 remains, and no element of the schemas is
removed. A SARIF 2.1.0 log differs from a SARIF 2.2 log in its `version`
and `$schema` values; beyond these, SARIF 2.2 only adds properties and
values. The main changes are:

- #strong[Severity and confidence.] Results and rules can state a
  `securitySeverity` and a `precision`, numbers from 0.0 to 100.0; a
  result inherits both from its rule.
- #strong[Suppressions with a reason.] A suppression can name the kind
  of its justification through `justificationType`.
- #strong[Identity of a log.] A `sarifLog` can carry a `guid`, and SARIF
  2.2 states what equal and different GUIDs of two logs mean.
- #strong[Notifications with related locations.] A notification can
  point to `relatedLocations`, as a result can.
- #strong[New values] for artifact roles, column kinds, thread flow
  location kinds, and sample source languages.
- #strong[Clarified rules] for the case of property names, for embedded
  links in messages, and for the computation of `result.level`.
- #strong[Schemas] in JSON Schema 2020-12, with shared definitions for
  GUIDs and languages.
- #strong[Safety, security, and data protection] in a section of its
  own.
- #strong[Structure.] The specification follows the current OASIS
  template, and its sources are Markdown files.

#pagebreak(weak: true)
= File Format
<file-format-changes>
This section describes the changes of the SARIF file format by kind of
change. Appendix #link(<sarif-schema-changes>)[D.1] lists the changes of
the schema element by element, and appendix #link(<prose-changes>)[D.3]
the sections whose text changed.

== New Properties
<new-properties>
/ `result.securitySeverity` and `reportingDescriptor.securitySeverity` (sections 5.27.27 and 5.49.16 of SARIF 2.2): A
    number between 0.0 and 100.0 inclusive that estimates the severity
    of the class of vulnerabilities a result or rule finds. A result
    without the property inherits it from its rule. A tool may derive
    the value from external metrics such as CVSS; values of different
    rules or tools are in general not comparable.
/ `result.precision` and `reportingDescriptor.precision` (sections 5.27.26 and 5.49.15): A
    number between 0.0 and 100.0 inclusive that states the confidence of
    the tool or its maintainer that a result is a true positive,
    inherited by a result from its rule in the same way.
/ `suppression.justificationType` (section 5.35.7): One of
    `FixDeferred`, `NotForRelease`, `RiskAccepted`, `ToolNoise`, and
    `VulnerabilityNotFeasible`, so that the reason for a suppression can
    be processed without parsing the free-text `justification`.
/ `sarifLog.guid` (section 5.13.6): A GUID that identifies a log as a
    bundle of runs, for example while it passes through a results
    processing pipeline.
/ `notification.relatedLocations` (section 5.58.10): Locations relevant
    to understanding a notification, distinguished from the locations
    its condition applies to.

#quote(block: true)[
Editor's note: SARIF 2.2 CSD01 lists neither `securitySeverity` nor
`precision` in its section 4.2. Its schema has no `justificationType`
property in the `suppression` object, and it describes the new `$.guid`
as "identifier for the external property file".
]

== New Values
<new-values>
/ `artifact.roles` (section 5.24.6): `scannedFile` is new. The SARIF 2.2
    schema also lists `conversionSource`, `externalPropertyFile`, and
    `repositoryRoot`, which the prose of SARIF 2.1.0 defined but its
    schema did not allow.
/ `run.columnKind` (section 5.14.27): `bytes` is new: column numbers
    count bytes from the start of the line.
/ `threadFlowLocation.kinds` (section 5.38.8): New well-known kinds
    describe exceptions (`throw`, `catch`, `unwind`), non-local jumps
    (`setjmp`, `longjmp`), and the flow of secrets and undefined data
    (`sensitive`, `expose`, `uninitialized`).
/ Sample `sourceLanguage` values (Appendix 9): `algol68`, `assembler`,
    `sarif`, `systemverilog`, and `zig` are new.

#quote(block: true)[
Editor's note: the SARIF 2.2 CSD01 schema does not yet allow `bytes` for
`columnKind`, and the description of `threadFlowLocation.kinds` in the
schema does not name the new kinds.
]

== Clarified Rules
<clarified-rules>
/ Case of property names (section 5.1): Property names are case
    sensitive, as in JSON; names that differ only in case are different
    names. A SARIF file should not contain variations of required
    property names that differ only in case.
/ GUID-valued strings (section 5.5.3): Equal GUIDs on the root objects
    of two SARIF files state that their content is the same, different
    GUIDs that the files differ. Hashing the text is not a reliable
    test, as line endings differ between copies.
/ Messages with embedded links (section 5.11.6): The rules for escaping
    square brackets and for link destinations that contain parentheses
    are stated with examples. `multiformatMessageString.text` can
    contain embedded links (section 5.12.3).
/ Computation of `result.level` (section 5.27.10): The algorithm is
    corrected: a `level` present on the result applies regardless of the
    rule metadata.
/ The location owner (section 3.2.4): The notation `theLocationOwner`
    names the `result` or `notification` object whose `locations`
    contain a location, so that the rules for locations apply to both
    kinds of objects.
/ Other sections: Examples of expiry dates are added (section 5.9), and
    examples in sections such as 5.33.7 (`logicalLocation.kind`) and
    Appendix 10.4 (comprehensive SARIF file) are corrected.

#pagebreak(weak: true)
= Schemas
<schema-changes>
Both schemas of SARIF 2.2 use JSON Schema 2020-12. The SARIF schema of
SARIF 2.1.0 used JSON Schema draft-04, the external property file schema
already 2020-12. In consequence, definitions are held in `$defs` instead
of `definitions`, and references point there.

Beyond the new properties and values of section
#link(<file-format-changes>)[3]:

- The constraints of GUID-valued properties and of the `language`
  properties are held once, in the definitions `guid` and `language`,
  and referenced; the constraints themselves are unchanged.
- `version` takes the single value `2.2`, in a SARIF log and in an
  external property file.
- The external property file schema refers to the SARIF schema of the
  same version.

Appendices #link(<sarif-schema-changes>)[D.1] and
#link(<external-schema-changes>)[D.2] list every new and changed
element.

#quote(block: true)[
Editor's note: section 4.2 of SARIF 2.2 CSD01 does not mention the
change of the schema dialect.
]

#pagebreak(weak: true)
= Safety, Security, and Data Protection
<security-changes>
SARIF 2.2 adds section 7 "Safety, Security and Data Protection". It
requires that the safety, security, and data protection requirements of
the context in which SARIF is used are enforced by SARIF implementations
and processes, repeats the security considerations of JSON, and states
rules for content rendered to people:

- producers should not emit HTML in messages and put code or other
  executable content in Markdown code blocks or code spans,
- consumers use a Markdown processor hardened against deeply nested
  markup,
- consumers disable HTML processing or sanitize the resulting HTML, and
- consumers remove the actions of links or keep only links known to be
  safe.

It also points to data that can leave its intended scope, for example
through external property file references or artifact locations outside
the analyzed directory tree.

#pagebreak(weak: true)
= Structure of the Specification
<structure-changes>
SARIF 2.2 follows the current OASIS template for specifications:

- New chapters come first: Scope (1), Definitions and Acronyms (2), and
  Document Conventions (3). The terms and conventions of SARIF 2.1.0
  chapters 1 and 2 move there.
- The chapters of SARIF 2.1.0 keep their order: Introduction becomes 4,
  File Format 5, External Property File Format 6, and Conformance 8,
  after the new chapter 7 on safety, security, and data protection.
- Normative material outside the chapters is in annexes A to D (license
  and status, references, fingerprints, converters), informative
  material in appendices 1 to 11 (from acknowledgments to MIME types).
- The sources are Markdown files, rendered to Markdown, HTML, and PDF;
  SARIF 2.1.0 was a word-processor document.

Within the file format, every object and property keeps its position, so
a section number of SARIF 2.1.0 of the form 3.x.y becomes 5.x.y in SARIF
2.2. Appendix #link(<renumbered-sections>)[D.3.4] maps the chapters and
objects.

#pagebreak(weak: true)
= Conformance
<conformance-changes>
The conformance targets of SARIF 2.1.0 remain: SARIF log file, SARIF
producer, direct producer, converter, SARIF post-processor, SARIF
consumer, viewer, result management system, and engineering system.
Their clauses change only in wording and in the numbers of the sections
they cite.

#pagebreak(weak: true)
= Migration
<migration>
== Producers
<migration-producers>
- Write `version` `2.2` and the `$schema` of SARIF 2.2, in logs and in
  external property files.
- Use `securitySeverity` and `precision` on rules, and on results where
  a result differs from its rule.
- Give suppressions a `justificationType` and logs a stable `guid` where
  a downstream process benefits.
- Keep property names in the case the specification defines.
- Follow section 7 of SARIF 2.2 for content that consumers render.

== Consumers
<migration-consumers>
- Accept both versions: a SARIF 2.1.0 log is a SARIF 2.2 log apart from
  `version` and `$schema`.
- Expect the new properties and values; treat unknown values of open
  sets such as `threadFlowLocation.kinds` as the specification allows.
- Inherit `securitySeverity` and `precision` from the rule where a
  result does not state them.
- Render messages as section 7 of SARIF 2.2 requires: no unsanitized
  HTML, no actionable links that are not known to be safe.

== Converting Logs
<migration-conversion>
A SARIF 2.1.0 log becomes a SARIF 2.2 log by changing `version` and
`$schema`. Producers can add the new properties afterwards where they
hold the data.

#pagebreak(weak: true)
#heading(level: 1, numbering: none)[Appendix A. References]
<references>
This appendix contains the references that are used in this document.

While any hyperlinks included in this appendix were valid at the time of
publication, OASIS cannot guarantee their long-term validity.

#heading(level: 2, numbering: none)[A.1 Normative References]
<normative-references>
#strong[\[]#label("The following documents are referenced in such a way that some or all of their content constitutes requirements of this document.")#strong[The
following documents are referenced in such a way that some or all of
their content constitutes requirements of this document.\]]

#strong[\[]<SARIF-v2.1.0>#strong[SARIF-v2.1.0\]] #emph[Static Analysis
Results Interchange Format (SARIF) Version 2.1.0 Plus Errata 01]. Edited
by Michael C. Fanning and Laurence J. Golding. 28 August 2023. OASIS
Standard incorporating Approved Errata.
#link("https://docs.oasis-open.org/sarif/sarif/v2.1.0/errata01/os/sarif-v2.1.0-errata01-os-complete.html").
Latest stage:
#link("https://docs.oasis-open.org/sarif/sarif/v2.1.0/sarif-v2.1.0.html").

#strong[\[]<SARIF-v2.2>#strong[SARIF-v2.2\]] #emph[Static Analysis
Results Interchange Format (SARIF) Version 2.2]. Edited by Michael
Fanning and Stefan Hagen. 09 October 2026. OASIS Committee Specification
Draft 01.
#link("https://docs.oasis-open.org/sarif/sarif/v2.2/csd01/sarif-v2.2-csd01.html").
Latest stage:
#link("https://docs.oasis-open.org/sarif/sarif/v2.2/sarif-v2.2.html").

#heading(level: 2, numbering: none)[A.2 Informative References]
<informative-references>
#strong[\[]#label("What's-New-CSAF-v2.1")#strong[What's-New-CSAF-v2.1\]]
#emph[What's New in CSAF Version 2.1]. Edited by Stefan Hagen and Thomas
Schmidt. 16 December 2026. OASIS Committee Note Draft 01.
#link("https://docs.oasis-open.org/csaf/whats-new-csaf/v2.1/cnd01/whats-new-csaf-v2.1-cnd01.html").
Latest stage:
#link("https://docs.oasis-open.org/csaf/whats-new-csaf/v2.1/whats-new-csaf-v2.1.html").

#pagebreak(weak: true)
#heading(level: 1, numbering: none)[Appendix B. Acknowledgments]
<acknowledgments>
The following individuals have participated in the creation of this
document and are gratefully acknowledged:

#strong[SARIF TC Members:]

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([First Name], [Last Name], [Company],),
    table.hline(),
    [\(to be completed)], [], [],
  )]
  , kind: table
  )

#pagebreak(weak: true)
#heading(level: 1, numbering: none)[Appendix C. Revision History]
<revision-history>
Revision tracking is publicly available in the version control system at
#link("https://github.com/oasis-tcs/sarif-spec/commits/main").

#pagebreak(weak: true)
#heading(level: 1, numbering: none)[Appendix D. Change Tables]
<change-tables>
The tables in this appendix compare the JSON schemas and the prose of
SARIF 2.1.0 Errata 01 \[#link(<SARIF-v2.1.0>)[SARIF-v2.1.0]\] and SARIF
2.2 \[#link(<SARIF-v2.2>)[SARIF-v2.2]\] element by element and section
by section. A schema element is named by its path; a definition by
`$['$defs']` followed by its name, also where SARIF 2.1.0 calls the
definitions `definitions`. An element defined through a reference to a
definition is not repeated below it: the changes of the definition
apply. Titles and descriptions of elements are not compared. The schema
tables list what the schemas allow: values that only the prose defines,
such as the new well-known kinds of `threadFlowLocation.kinds`, the new
sample `sourceLanguage` values, and `bytes` for `run.columnKind`, are
listed in #link(<new-values>)[3.2].

#heading(level: 2, numbering: none)[D.1 SARIF Schema]
<sarif-schema-changes>
The schema dialect changes: `http://json-schema.org/draft-04/schema#`
\-\> `https://json-schema.org/draft/2020-12/schema`.

#heading(level: 3, numbering: none)[D.1.1 New Elements]
<new-sarif-elements>
#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (left,left,),
    table.header([Element], [Title or Reference],),
    table.hline(),
    [`$['$defs'].guid`], [A stable, unique identifier for many entities
    in the form of a GUID.],
    [`$['$defs'].language`], [The language of the messages emitted into
    the log file during this run (expressed as an ISO 639-1 two-letter
    lowercase culture code) and an optional region (expressed as an ISO
    3166-1 two-letter uppercase subculture code associated with a
    country or region).],
    [`$['$defs'].notification.relatedLocations`], [A set of locations
    relevant to this notification.],
    [`$['$defs'].notification.relatedLocations[*]`], [see
    `$['$defs'].location`],
    [`$['$defs'].reportingDescriptor.precision`], [A number between 0.0
    and 100.0 inclusive, representing the tool or tool maintainer's
    confidence that results produced by the rule are true positives.],
    [`$['$defs'].reportingDescriptor.securitySeverity`], [A number
    between 0.0 and 100.0 inclusive, representing the severity of the
    class of vulnerabilities found by results produced by the rule.],
    [`$['$defs'].result.precision`], [A number between 0.0 and 100.0
    inclusive, representing the tool or tool maintainer's confidence
    that this result is a true positive.],
    [`$['$defs'].result.securitySeverity`], [A number between 0.0 and
    100.0 inclusive, representing the severity of the class of
    vulnerabilities found by this result.],
    [`$.guid`], [A stable, unique identifier for the external property
    file in the form of a GUID.],
  )]
  , caption: [Elements new in the SARIF Schema of SARIF 2.2.]
  , kind: table
  )
<tab:new-sarif>

#heading(level: 3, numbering: none)[D.1.2 Changed Elements]
<changed-sarif-elements>
#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (left,left,),
    table.header([Element], [Change],),
    table.hline(),
    [`$['$defs'].artifact.roles[*]`], [values added: `conversionSource`,
    `externalPropertyFile`, `repositoryRoot`, `scannedFile`],
    [`$['$defs'].externalProperties.version`], [values added: `2.2`\;
    values removed: `2.1.0`],
    [`$['$defs'].externalProperties.guid`], [constraints moved into the
    shared definition `$['$defs'].guid`],
    [`$['$defs'].externalPropertyFileReference.guid`], [constraints
    moved into the shared definition `$['$defs'].guid`],
    [`$['$defs'].reportingDescriptor.guid`], [constraints moved into the
    shared definition `$['$defs'].guid`],
    [`$['$defs'].reportingDescriptorReference.guid`], [constraints moved
    into the shared definition `$['$defs'].guid`],
    [`$['$defs'].result.guid`], [constraints moved into the shared
    definition `$['$defs'].guid`],
    [`$['$defs'].run.language`], [constraints moved into the shared
    definition `$['$defs'].language`],
    [`$['$defs'].runAutomationDetails.guid`], [constraints moved into
    the shared definition `$['$defs'].guid`],
    [`$['$defs'].suppression.guid`], [constraints moved into the shared
    definition `$['$defs'].guid`],
    [`$['$defs'].toolComponent.guid`], [constraints moved into the
    shared definition `$['$defs'].guid`],
    [`$['$defs'].toolComponent.language`], [constraints moved into the
    shared definition `$['$defs'].language`],
    [`$['$defs'].toolComponentReference.guid`], [constraints moved into
    the shared definition `$['$defs'].guid`],
    [`$.version`], [values added: `2.2`\; values removed: `2.1.0`],
  )]
  , caption: [Elements changed in the SARIF Schema from SARIF 2.1.0 to
  SARIF 2.2.]
  , kind: table
  )
<tab:changed-sarif>

#heading(level: 3, numbering: none)[D.1.3 Removed Elements]
<removed-sarif-elements>
None.

#heading(level: 2, numbering: none)[D.2 External Property File Schema]
<external-schema-changes>
#heading(level: 3, numbering: none)[D.2.1 New Elements]
<new-external-elements>
None.

#heading(level: 3, numbering: none)[D.2.2 Changed Elements]
<changed-external-elements>
#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    table.header([Element], [Change],),
    table.hline(),
    [`$.version`], [values added: `2.2`\; values removed: `2.1.0`],
  )]
  , caption: [Elements changed in the External Property File Schema from
  SARIF 2.1.0 to SARIF 2.2.]
  , kind: table
  )
<tab:changed-external>

#heading(level: 3, numbering: none)[D.2.3 Removed Elements]
<removed-external-elements>
None.

#heading(level: 2, numbering: none)[D.3 Prose]
<prose-changes>
#heading(level: 3, numbering: none)[D.3.1 New Sections]
<new-sections>
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([SARIF 2.2], [Title], [Words],),
    table.hline(),
    [1], [Scope], [168],
    [2], [Definitions and Acronyms], [0],
    [2.1], [Definitions], [0],
    [2.1.1], [Terms Defined Elsewhere], [86],
    [2.2], [Abbreviations and Acronyms], [12],
    [3], [Document Conventions], [0],
    [3.1], [Key Words], [68],
    [3.2], [Typographical Conventions], [17],
    [4.2], [Changes From the Previous Version (2.1)], [0],
    [4.2.1], [File Format Extensions], [312],
    [4.2.2], [Other changes], [81],
    [5.13.6], [`guid` Property], [53],
    [5.27.26], [`precision` Property], [168],
    [5.27.27], [`securitySeverity` Property], [195],
    [5.35.7], [`justificationType` Property], [369],
    [5.49.15], [`precision` Property], [200],
    [5.49.16], [`securitySeverity` Property], [232],
    [5.58.10], [`relatedLocations` Property], [85],
    [7], [Safety, Security and Data Protection], [756],
    [Annex A], [License, Document Status and Notices], [9],
    [A.1], [Document Status], [163],
    [A.2], [License and Notices], [773],
    [Annex B], [References], [89],
  )]
  , caption: [Sections of SARIF 2.2 without a counterpart in SARIF
  2.1.0.]
  , kind: table
  )
<tab:new-sections>

#heading(level: 3, numbering: none)[D.3.2 Changed Sections]
<changed-sections>
Sections whose text changed in more than 5 % of their words, after
renumbering and markup are set aside.

#figure(
  align(center)[#table(
    columns: (20%, 20%, 20%, 20%, 20%),
    align: (left,left,left,left,left,),
    table.header([SARIF 2.1.0], [SARIF 2.2], [Title], [Words
      Changed], [Share],),
    table.hline(),
    [1.2], [2.1.2], [Terms Defined in this Document], [223], [12 %],
    [2.5], [3.2.4], [Commonly Used Objects], [37], [19 %],
    [3.1], [5.1], [General], [79], [36 %],
    [3.5.3], [5.5.3], [GUID-valued Strings], [92], [39 %],
    [3.11.6], [5.11.6], [Messages with Embedded Links], [214], [21 %],
    [3.12.3], [5.12.3], [`text` Property], [4], [8 %],
    [3.13.1], [5.13.1], [General], [3], [7 %],
    [3.14.27], [5.14.27], [`columnKind` Property], [56], [23 %],
    [3.22.1], [5.22.1], [General], [5], [6 %],
    [3.24.6], [5.24.6], [`roles` Property], [35], [5 %],
    [3.27.10], [5.27.10], [`level` Property], [22], [6 %],
    [3.28.2], [5.28.2], [`id` Property], [10], [5 %],
    [3.38.8], [5.38.8], [`kinds` Property], [217], [31 %],
    [3.52.3], [5.52.3], [Reportingdescriptor Lookup], [8], [8 %],
    [3.58.4], [5.58.4], [`locations` Property], [10], [18 %],
    [5.3], [8.3], [Conformance Clause 2: SARIF Producer], [2], [5 %],
    [5.4], [8.4], [Conformance Clause 3: Direct Producer], [3], [5 %],
    [5.5], [8.5], [Conformance Clause 4: Converter], [3], [6 %],
    [5.7], [8.7], [Conformance Clause 6: SARIF Consumer], [2], [5 %],
    [5.10], [8.10], [Conformance Clause 9: Engineering
    System], [12], [33 %],
    [1.3], [B.1], [Normative References], [33], [7 %],
    [1.4], [B.2], [Informative References], [28], [20 %],
    [Appendix A], [Appendix 1], [Acknowledgments], [182], [55 %],
    [Appendix L], [Appendix 2], [Revision History], [903], [100 %],
    [K.4], [Appendix 10.4], [Comprehensive SARIF File], [88], [7 %],
    [Appendix M], [Appendix 11], [MIME Types and File Name
    Extensions], [30], [47 %],
  )]
  , caption: [Sections changed from SARIF 2.1.0 to SARIF 2.2, by the
  share of words changed.]
  , kind: table
  )
<tab:changed-sections>

#heading(level: 3, numbering: none)[D.3.3 Removed Sections]
<removed-sections>
#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([SARIF 2.1.0], [Title], [Words],),
    table.hline(),
    [1.1], [IPR Policy], [66],
    [2], [Conventions], [0],
    [2.1], [General], [8],
  )]
  , caption: [Sections of SARIF 2.1.0 without a counterpart in SARIF
  2.2.]
  , kind: table
  )
<tab:removed-sections>

#heading(level: 3, numbering: none)[D.3.4 Renumbered Sections]
<renumbered-sections>
#figure(
  align(center)[#table(
    columns: (33.33%, 33.33%, 33.33%),
    align: (left,left,left,),
    table.header([SARIF 2.1.0], [SARIF 2.2], [Title],),
    table.hline(),
    [1.2], [2.1.2], [Terms Defined in this Document],
    [2.2], [3.2.1], [Format Examples],
    [2.3], [3.2.2], [Property Notation],
    [2.4], [3.2.3], [Syntax Notation],
    [2.5], [3.2.4], [Commonly Used Objects],
    [1], [4], [Introduction],
    [1.5], [4.1], [Trademarks],
    [3], [5], [File Format],
    [3.1], [5.1], [General],
    [3.2], [5.2], [SARIF File Naming Convention],
    [3.3], [5.3], [`artifactContent` Object],
    [3.4], [5.4], [`artifactLocation` Object],
    [3.5], [5.5], [String Properties],
    [3.6], [5.6], [Object Properties],
    [3.7], [5.7], [Array Properties],
    [3.8], [5.8], [Property Bags],
    [3.9], [5.9], [Date/time Properties],
    [3.10], [5.10], [URI-valued Properties],
    [3.11], [5.11], [`message` Object],
    [3.12], [5.12], [`multiformatMessageString` Object],
    [3.13], [5.13], [`sarifLog` Object],
    [3.14], [5.14], [`run` Object],
    [3.15], [5.15], [`externalPropertyFileReferences` Object],
    [3.16], [5.16], [`externalPropertyFileReference` Object],
    [3.17], [5.17], [`runAutomationDetails` Object],
    [3.18], [5.18], [`tool` Object],
    [3.19], [5.19], [`toolComponent` Object],
    [3.20], [5.20], [`invocation` Object],
    [3.21], [5.21], [`attachment` Object],
    [3.22], [5.22], [`conversion` Object],
    [3.23], [5.23], [`versionControlDetails` Object],
    [3.24], [5.24], [`artifact` Object],
    [3.25], [5.25], [`specialLocations` Object],
    [3.26], [5.26], [`translationMetadata` Object],
    [3.27], [5.27], [`result` Object],
    [3.28], [5.28], [`location` Object],
    [3.29], [5.29], [`physicalLocation` Object],
    [3.30], [5.30], [`region` Object],
    [3.31], [5.31], [`rectangle` Object],
    [3.32], [5.32], [`address` Object],
    [3.33], [5.33], [`logicalLocation` Object],
    [3.34], [5.34], [`locationRelationship` Object],
    [3.35], [5.35], [`suppression` Object],
    [3.36], [5.36], [`codeFlow` Object],
    [3.37], [5.37], [`threadFlow` Object],
    [3.38], [5.38], [`threadFlowLocation` Object],
    [3.39], [5.39], [`graph` Object],
    [3.40], [5.40], [`node` Object],
    [3.41], [5.41], [`edge` Object],
    [3.42], [5.42], [`graphTraversal` Object],
    [3.43], [5.43], [`edgeTraversal` Object],
    [3.44], [5.44], [`stack` Object],
    [3.45], [5.45], [`stackFrame` Object],
    [3.46], [5.46], [`webRequest` Object],
    [3.47], [5.47], [`webResponse` Object],
    [3.48], [5.48], [`resultProvenance` Object],
    [3.49], [5.49], [`reportingDescriptor` Object],
    [3.50], [5.50], [`reportingConfiguration` Object],
    [3.51], [5.51], [`configurationOverride` Object],
    [3.52], [5.52], [`reportingDescriptorReference` Object],
    [3.53], [5.53], [`reportingDescriptorRelationship` Object],
    [3.54], [5.54], [`toolComponentReference` Object],
    [3.55], [5.55], [`fix` Object],
    [3.56], [5.56], [`artifactChange` Object],
    [3.57], [5.57], [`replacement` Object],
    [3.58], [5.58], [`notification` Object],
    [3.59], [5.59], [`exception` Object],
    [4], [6], [External property file format],
    [4.1], [6.1], [General],
    [4.2], [6.2], [External Property File Naming Convention],
    [4.3], [6.3], [`externalProperties` Object],
    [5], [8], [Conformance],
    [5.1], [8.1], [Conformance Targets],
    [5.2], [8.2], [Conformance Clause 1: SARIF Log File],
    [5.3], [8.3], [Conformance Clause 2: SARIF Producer],
    [5.4], [8.4], [Conformance Clause 3: Direct Producer],
    [5.5], [8.5], [Conformance Clause 4: Converter],
    [5.6], [8.6], [Conformance Clause 5: SARIF Post-Processor],
    [5.7], [8.7], [Conformance Clause 6: SARIF Consumer],
    [5.8], [8.8], [Conformance Clause 7: Viewer],
    [5.9], [8.9], [Conformance Clause 8: Result Management System],
    [5.10], [8.10], [Conformance Clause 9: Engineering System],
    [1.3], [B.1], [Normative References],
    [1.4], [B.2], [Informative References],
    [Appendix B], [Annex C], [Use of Fingerprints by Result Management
    Systems],
    [Appendix D], [Annex D], [Production of SARIF by Converters],
    [Appendix A], [Appendix 1], [Acknowledgments],
    [Appendix L], [Appendix 2], [Revision History],
    [Appendix C], [Appendix 3], [Use of SARIF by Log File Viewers],
    [Appendix E], [Appendix 4], [Locating Rule and Notification
    Metadata],
    [Appendix F], [Appendix 5], [Producing Deterministic SARIF Log
    Files],
    [F.1], [Appendix 5.1], [General],
    [F.2], [Appendix 5.2], [Non-Deterministic File Format Elements],
    [F.3], [Appendix 5.3], [Array and Dictionary Element Ordering],
    [F.4], [Appendix 5.4], [Absolute Paths],
    [F.5], [Appendix 5.5], [Inherently Non-Deterministic Tools],
    [F.6], [Appendix 5.6], [Compensating for Non-Deterministic Output],
    [F.7], [Appendix 5.7], [Interaction Between Determinism and
    Baselining],
    [Appendix G], [Appendix 6], [Guidance on Fixes],
    [Appendix H], [Appendix 7], [Diagnosing Results in Generated Files],
    [Appendix I], [Appendix 8], [Detecting Incomplete Result Sets],
    [Appendix J], [Appendix 9], [Sample `sourceLanguage` Values],
    [Appendix K], [Appendix 10], [Examples],
    [K.1], [Appendix 10.1], [Minimal Valid SARIF Log File],
    [K.2], [Appendix 10.2], [Minimal Recommended SARIF Log File with
    Source Information],
    [K.3], [Appendix 10.3], [Minimal Recommended SARIF Log File without
    Source Information],
    [K.4], [Appendix 10.4], [Comprehensive SARIF File],
    [Appendix M], [Appendix 11], [MIME Types and File Name Extensions],
  )]
  , caption: [Chapters and objects of SARIF 2.1.0 and their numbers in
  SARIF 2.2.]
  , kind: table
  )
<tab:renumbered-sections>
