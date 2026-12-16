# Structure of the Specification{#structure-changes}

SARIF 2.2 follows the current OASIS template for specifications:

- New chapters come first: Scope (1), Definitions and Acronyms (2), and Document Conventions (3).
  The terms and conventions of SARIF 2.1.0 chapters 1 and 2 move there.
- The chapters of SARIF 2.1.0 keep their order: Introduction becomes 4, File Format 5, External Property File Format 6,
  and Conformance 8, after the new chapter 7 on safety, security, and data protection.
- Normative material outside the chapters is in annexes A to D (license and status, references, fingerprints, converters),
  informative material in appendices 1 to 11 (from acknowledgments to MIME types).
- The sources are Markdown files, rendered to Markdown, HTML, and PDF; SARIF 2.1.0 was a word-processor document.

Within the file format, every object and property keeps its position, so a section number of SARIF 2.1.0 of the form 3.x.y
becomes 5.x.y in SARIF 2.2.
Appendix [sec](#renumbered-sections) maps the chapters and objects.
