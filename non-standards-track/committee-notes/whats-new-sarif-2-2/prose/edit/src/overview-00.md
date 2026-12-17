# Overview{#overview}

SARIF 2.2 keeps the object model of SARIF 2.1.0: every object, property, and value of SARIF 2.1.0 remains, and no element of the schemas is removed.
A SARIF 2.1.0 log differs from a SARIF 2.2 log in its `version` and `$schema` values; beyond these, SARIF 2.2 only adds properties and values.
The main changes are:

- **Severity and confidence.**
  Results and rules can state a `securitySeverity` and a `precision`, numbers from 0.0 to 100.0;
  a result inherits both from its rule.
- **Suppressions with a reason.**
  A suppression can name the kind of its justification through `justificationType`.
- **Identity of a log.**
  A `sarifLog` can carry a `guid`, and SARIF 2.2 states what equal and different GUIDs of two logs mean.
- **Notifications with related locations.**
  A notification can point to `relatedLocations`, as a result can.
- **New values** for artifact roles, column kinds, thread flow location kinds, and sample source languages.
- **Clarified rules** for the case of property names, for embedded links in messages, and for the computation of `result.level`.
- **Schemas** in JSON Schema 2020-12, with shared definitions for GUIDs and languages.
- **Safety, security, and data protection** in a section of its own.
- **Structure.** The specification follows the current OASIS template, and its sources are Markdown files.
