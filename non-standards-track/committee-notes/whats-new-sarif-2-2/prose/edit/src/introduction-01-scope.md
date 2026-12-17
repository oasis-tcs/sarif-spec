## Scope

This Committee Note compares two stages of the Static Analysis Results Interchange Format:

- SARIF 2.1.0 Plus Errata 01, an OASIS Standard incorporating Approved Errata [cite](#SARIF-v2.1.0), and
- SARIF 2.2 as approved as Committee Specification Draft 01 [cite](#SARIF-v2.2).

It helps readers who know SARIF 2.1.0 to find what is new and what changed in SARIF 2.2,
and it points to the sections of SARIF 2.2 that state the details.
The SARIF 2.2 specification is self-contained: this note does not add or change requirements.

SARIF 2.2 lists its changes in its section 4.2 "Changes From the Previous Version (2.1)".
This note builds on that list and adds what a comparison of the schemas and of the prose found beyond it.

Section [sec](#overview) summarizes the changes.
Sections [sec](#file-format-changes) to [sec](#conformance-changes) describe them by part of the specification.
Section [sec](#migration) gives guidance for producers and consumers.
[sec](#change-tables) lists the changes of the schemas element by element and of the prose section by section.

> Editor's note: SARIF 2.2 will see further stages before it becomes an OASIS Standard.
> This note follows the stage it names in [cite](#SARIF-v2.2); the tables of appendix D are derived from that stage
> and are re-derived for a later one.
