# Appendix D. Change Tables

The tables in this appendix compare the JSON schemas and the prose of
SARIF 2.1.0 Errata 01 [cite](#SARIF-v2.1.0) and SARIF 2.2 [cite](#SARIF-v2.2) element by element and section by section.
A schema element is named by its path; a definition by `$['$defs']` followed by its name,
also where SARIF 2.1.0 calls the definitions `definitions`.
An element defined through a reference to a definition is not repeated below it: the changes of the definition apply.
Titles and descriptions of elements are not compared.
The schema tables list what the schemas allow: values that only the prose defines, such as the new well-known kinds of
`threadFlowLocation.kinds`, the new sample `sourceLanguage` values, and `bytes` for `run.columnKind`, are listed in [sec](#new-values).

## D.1 SARIF Schema{#sarif-schema-changes}

The schema dialect changes: `http://json-schema.org/draft-04/schema#` -> `https://json-schema.org/draft/2020-12/schema`.

### D.1.1 New Elements{#new-sarif-elements}

| Element | Title or Reference |
|:---|:---|
| `$['$defs'].guid` | A stable, unique identifier for many entities in the form of a GUID. |
| `$['$defs'].language` | The language of the messages emitted into the log file during this run (expressed as an ISO 639-1 two-letter lowercase culture code) and an optional region (expressed as an ISO 3166-1 two-letter uppercase subculture code associated with a country or region). |
| `$['$defs'].notification.relatedLocations` | A set of locations relevant to this notification. |
| `$['$defs'].notification.relatedLocations[*]` | see `$['$defs'].location` |
| `$['$defs'].reportingDescriptor.precision` | A number between 0.0 and 100.0 inclusive, representing the tool or tool maintainer's confidence that results produced by the rule are true positives. |
| `$['$defs'].reportingDescriptor.securitySeverity` | A number between 0.0 and 100.0 inclusive, representing the severity of the class of vulnerabilities found by results produced by the rule. |
| `$['$defs'].result.precision` | A number between 0.0 and 100.0 inclusive, representing the tool or tool maintainer's confidence that this result is a true positive. |
| `$['$defs'].result.securitySeverity` | A number between 0.0 and 100.0 inclusive, representing the severity of the class of vulnerabilities found by this result. |
| `$.guid` | A stable, unique identifier for the external property file in the form of a GUID. |

Table: Elements new in the SARIF Schema of SARIF 2.2.{#tab:new-sarif}

### D.1.2 Changed Elements{#changed-sarif-elements}

| Element | Change |
|:---|:---|
| `$['$defs'].artifact.roles[*]` | values added: `conversionSource`, `externalPropertyFile`, `repositoryRoot`, `scannedFile` |
| `$['$defs'].externalProperties.version` | values added: `2.2`; values removed: `2.1.0` |
| `$['$defs'].externalProperties.guid` | constraints moved into the shared definition `$['$defs'].guid` |
| `$['$defs'].externalPropertyFileReference.guid` | constraints moved into the shared definition `$['$defs'].guid` |
| `$['$defs'].reportingDescriptor.guid` | constraints moved into the shared definition `$['$defs'].guid` |
| `$['$defs'].reportingDescriptorReference.guid` | constraints moved into the shared definition `$['$defs'].guid` |
| `$['$defs'].result.guid` | constraints moved into the shared definition `$['$defs'].guid` |
| `$['$defs'].run.language` | constraints moved into the shared definition `$['$defs'].language` |
| `$['$defs'].runAutomationDetails.guid` | constraints moved into the shared definition `$['$defs'].guid` |
| `$['$defs'].suppression.guid` | constraints moved into the shared definition `$['$defs'].guid` |
| `$['$defs'].toolComponent.guid` | constraints moved into the shared definition `$['$defs'].guid` |
| `$['$defs'].toolComponent.language` | constraints moved into the shared definition `$['$defs'].language` |
| `$['$defs'].toolComponentReference.guid` | constraints moved into the shared definition `$['$defs'].guid` |
| `$.version` | values added: `2.2`; values removed: `2.1.0` |

Table: Elements changed in the SARIF Schema from SARIF 2.1.0 to SARIF 2.2.{#tab:changed-sarif}

### D.1.3 Removed Elements{#removed-sarif-elements}

None.

## D.2 External Property File Schema{#external-schema-changes}

### D.2.1 New Elements{#new-external-elements}

None.

### D.2.2 Changed Elements{#changed-external-elements}

| Element | Change |
|:---|:---|
| `$.version` | values added: `2.2`; values removed: `2.1.0` |

Table: Elements changed in the External Property File Schema from SARIF 2.1.0 to SARIF 2.2.{#tab:changed-external}

### D.2.3 Removed Elements{#removed-external-elements}

None.

## D.3 Prose{#prose-changes}

### D.3.1 New Sections{#new-sections}

| SARIF 2.2 | Title | Words |
|:---|:---|:---|
| 1 | Scope | 168 |
| 2 | Definitions and Acronyms | 0 |
| 2.1 | Definitions | 0 |
| 2.1.1 | Terms Defined Elsewhere | 86 |
| 2.2 | Abbreviations and Acronyms | 12 |
| 3 | Document Conventions | 0 |
| 3.1 | Key Words | 68 |
| 3.2 | Typographical Conventions | 17 |
| 4.2 | Changes From the Previous Version (2.1) | 0 |
| 4.2.1 | File Format Extensions | 312 |
| 4.2.2 | Other changes | 81 |
| 5.13.6 | `guid` Property | 53 |
| 5.27.26 | `precision` Property | 168 |
| 5.27.27 | `securitySeverity` Property | 195 |
| 5.35.7 | `justificationType` Property | 369 |
| 5.49.15 | `precision` Property | 200 |
| 5.49.16 | `securitySeverity` Property | 232 |
| 5.58.10 | `relatedLocations` Property | 85 |
| 7 | Safety, Security and Data Protection | 756 |
| Annex A | License, Document Status and Notices | 9 |
| A.1 | Document Status | 163 |
| A.2 | License and Notices | 773 |
| Annex B | References | 89 |

Table: Sections of SARIF 2.2 without a counterpart in SARIF 2.1.0.{#tab:new-sections}

### D.3.2 Changed Sections{#changed-sections}

Sections whose text changed in more than 5 % of their words, after renumbering and markup are set aside.

| SARIF 2.1.0 | SARIF 2.2 | Title | Words Changed | Share |
|:---|:---|:---|:---|:---|
| 1.2 | 2.1.2 | Terms Defined in this Document | 223 | 12 % |
| 2.5 | 3.2.4 | Commonly Used Objects | 37 | 19 % |
| 3.1 | 5.1 | General | 79 | 36 % |
| 3.5.3 | 5.5.3 | GUID-valued Strings | 92 | 39 % |
| 3.11.6 | 5.11.6 | Messages with Embedded Links | 214 | 21 % |
| 3.12.3 | 5.12.3 | `text` Property | 4 | 8 % |
| 3.13.1 | 5.13.1 | General | 3 | 7 % |
| 3.14.27 | 5.14.27 | `columnKind` Property | 56 | 23 % |
| 3.22.1 | 5.22.1 | General | 5 | 6 % |
| 3.24.6 | 5.24.6 | `roles` Property | 35 | 5 % |
| 3.27.10 | 5.27.10 | `level` Property | 22 | 6 % |
| 3.28.2 | 5.28.2 | `id` Property | 10 | 5 % |
| 3.38.8 | 5.38.8 | `kinds` Property | 217 | 31 % |
| 3.52.3 | 5.52.3 | Reportingdescriptor Lookup | 8 | 8 % |
| 3.58.4 | 5.58.4 | `locations` Property | 10 | 18 % |
| 5.3 | 8.3 | Conformance Clause 2: SARIF Producer | 2 | 5 % |
| 5.4 | 8.4 | Conformance Clause 3: Direct Producer | 3 | 5 % |
| 5.5 | 8.5 | Conformance Clause 4: Converter | 3 | 6 % |
| 5.7 | 8.7 | Conformance Clause 6: SARIF Consumer | 2 | 5 % |
| 5.10 | 8.10 | Conformance Clause 9: Engineering System | 12 | 33 % |
| 1.3 | B.1 | Normative References | 33 | 7 % |
| 1.4 | B.2 | Informative References | 28 | 20 % |
| Appendix A | Appendix 1 | Acknowledgments | 182 | 55 % |
| Appendix L | Appendix 2 | Revision History | 903 | 100 % |
| K.4 | Appendix 10.4 | Comprehensive SARIF File | 88 | 7 % |
| Appendix M | Appendix 11 | MIME Types and File Name Extensions | 30 | 47 % |

Table: Sections changed from SARIF 2.1.0 to SARIF 2.2, by the share of words changed.{#tab:changed-sections}

### D.3.3 Removed Sections{#removed-sections}

| SARIF 2.1.0 | Title | Words |
|:---|:---|:---|
| 1.1 | IPR Policy | 66 |
| 2 | Conventions | 0 |
| 2.1 | General | 8 |

Table: Sections of SARIF 2.1.0 without a counterpart in SARIF 2.2.{#tab:removed-sections}

### D.3.4 Renumbered Sections{#renumbered-sections}

| SARIF 2.1.0 | SARIF 2.2 | Title |
|:---|:---|:---|
| 1.2 | 2.1.2 | Terms Defined in this Document |
| 2.2 | 3.2.1 | Format Examples |
| 2.3 | 3.2.2 | Property Notation |
| 2.4 | 3.2.3 | Syntax Notation |
| 2.5 | 3.2.4 | Commonly Used Objects |
| 1 | 4 | Introduction |
| 1.5 | 4.1 | Trademarks |
| 3 | 5 | File Format |
| 3.1 | 5.1 | General |
| 3.2 | 5.2 | SARIF File Naming Convention |
| 3.3 | 5.3 | `artifactContent` Object |
| 3.4 | 5.4 | `artifactLocation` Object |
| 3.5 | 5.5 | String Properties |
| 3.6 | 5.6 | Object Properties |
| 3.7 | 5.7 | Array Properties |
| 3.8 | 5.8 | Property Bags |
| 3.9 | 5.9 | Date/time Properties |
| 3.10 | 5.10 | URI-valued Properties |
| 3.11 | 5.11 | `message` Object |
| 3.12 | 5.12 | `multiformatMessageString` Object |
| 3.13 | 5.13 | `sarifLog` Object |
| 3.14 | 5.14 | `run` Object |
| 3.15 | 5.15 | `externalPropertyFileReferences` Object |
| 3.16 | 5.16 | `externalPropertyFileReference` Object |
| 3.17 | 5.17 | `runAutomationDetails` Object |
| 3.18 | 5.18 | `tool` Object |
| 3.19 | 5.19 | `toolComponent` Object |
| 3.20 | 5.20 | `invocation` Object |
| 3.21 | 5.21 | `attachment` Object |
| 3.22 | 5.22 | `conversion` Object |
| 3.23 | 5.23 | `versionControlDetails` Object |
| 3.24 | 5.24 | `artifact` Object |
| 3.25 | 5.25 | `specialLocations` Object |
| 3.26 | 5.26 | `translationMetadata` Object |
| 3.27 | 5.27 | `result` Object |
| 3.28 | 5.28 | `location` Object |
| 3.29 | 5.29 | `physicalLocation` Object |
| 3.30 | 5.30 | `region` Object |
| 3.31 | 5.31 | `rectangle` Object |
| 3.32 | 5.32 | `address` Object |
| 3.33 | 5.33 | `logicalLocation` Object |
| 3.34 | 5.34 | `locationRelationship` Object |
| 3.35 | 5.35 | `suppression` Object |
| 3.36 | 5.36 | `codeFlow` Object |
| 3.37 | 5.37 | `threadFlow` Object |
| 3.38 | 5.38 | `threadFlowLocation` Object |
| 3.39 | 5.39 | `graph` Object |
| 3.40 | 5.40 | `node` Object |
| 3.41 | 5.41 | `edge` Object |
| 3.42 | 5.42 | `graphTraversal` Object |
| 3.43 | 5.43 | `edgeTraversal` Object |
| 3.44 | 5.44 | `stack` Object |
| 3.45 | 5.45 | `stackFrame` Object |
| 3.46 | 5.46 | `webRequest` Object |
| 3.47 | 5.47 | `webResponse` Object |
| 3.48 | 5.48 | `resultProvenance` Object |
| 3.49 | 5.49 | `reportingDescriptor` Object |
| 3.50 | 5.50 | `reportingConfiguration` Object |
| 3.51 | 5.51 | `configurationOverride` Object |
| 3.52 | 5.52 | `reportingDescriptorReference` Object |
| 3.53 | 5.53 | `reportingDescriptorRelationship` Object |
| 3.54 | 5.54 | `toolComponentReference` Object |
| 3.55 | 5.55 | `fix` Object |
| 3.56 | 5.56 | `artifactChange` Object |
| 3.57 | 5.57 | `replacement` Object |
| 3.58 | 5.58 | `notification` Object |
| 3.59 | 5.59 | `exception` Object |
| 4 | 6 | External property file format |
| 4.1 | 6.1 | General |
| 4.2 | 6.2 | External Property File Naming Convention |
| 4.3 | 6.3 | `externalProperties` Object |
| 5 | 8 | Conformance |
| 5.1 | 8.1 | Conformance Targets |
| 5.2 | 8.2 | Conformance Clause 1: SARIF Log File |
| 5.3 | 8.3 | Conformance Clause 2: SARIF Producer |
| 5.4 | 8.4 | Conformance Clause 3: Direct Producer |
| 5.5 | 8.5 | Conformance Clause 4: Converter |
| 5.6 | 8.6 | Conformance Clause 5: SARIF Post-Processor |
| 5.7 | 8.7 | Conformance Clause 6: SARIF Consumer |
| 5.8 | 8.8 | Conformance Clause 7: Viewer |
| 5.9 | 8.9 | Conformance Clause 8: Result Management System |
| 5.10 | 8.10 | Conformance Clause 9: Engineering System |
| 1.3 | B.1 | Normative References |
| 1.4 | B.2 | Informative References |
| Appendix B | Annex C | Use of Fingerprints by Result Management Systems |
| Appendix D | Annex D | Production of SARIF by Converters |
| Appendix A | Appendix 1 | Acknowledgments |
| Appendix L | Appendix 2 | Revision History |
| Appendix C | Appendix 3 | Use of SARIF by Log File Viewers |
| Appendix E | Appendix 4 | Locating Rule and Notification Metadata |
| Appendix F | Appendix 5 | Producing Deterministic SARIF Log Files |
| F.1 | Appendix 5.1 | General |
| F.2 | Appendix 5.2 | Non-Deterministic File Format Elements |
| F.3 | Appendix 5.3 | Array and Dictionary Element Ordering |
| F.4 | Appendix 5.4 | Absolute Paths |
| F.5 | Appendix 5.5 | Inherently Non-Deterministic Tools |
| F.6 | Appendix 5.6 | Compensating for Non-Deterministic Output |
| F.7 | Appendix 5.7 | Interaction Between Determinism and Baselining |
| Appendix G | Appendix 6 | Guidance on Fixes |
| Appendix H | Appendix 7 | Diagnosing Results in Generated Files |
| Appendix I | Appendix 8 | Detecting Incomplete Result Sets |
| Appendix J | Appendix 9 | Sample `sourceLanguage` Values |
| Appendix K | Appendix 10 | Examples |
| K.1 | Appendix 10.1 | Minimal Valid SARIF Log File |
| K.2 | Appendix 10.2 | Minimal Recommended SARIF Log File with Source Information |
| K.3 | Appendix 10.3 | Minimal Recommended SARIF Log File without Source Information |
| K.4 | Appendix 10.4 | Comprehensive SARIF File |
| Appendix M | Appendix 11 | MIME Types and File Name Extensions |

Table: Chapters and objects of SARIF 2.1.0 and their numbers in SARIF 2.2.{#tab:renumbered-sections}
