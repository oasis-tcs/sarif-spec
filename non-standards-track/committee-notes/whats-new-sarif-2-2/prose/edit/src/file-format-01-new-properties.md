## New Properties{#new-properties}

`result.securitySeverity` and `reportingDescriptor.securitySeverity` (sections 5.27.27 and 5.49.16 of SARIF 2.2)
:    A number between 0.0 and 100.0 inclusive that estimates the severity of the class of vulnerabilities a result or rule finds.
     A result without the property inherits it from its rule.
     A tool may derive the value from external metrics such as CVSS; values of different rules or tools are in general not comparable.

`result.precision` and `reportingDescriptor.precision` (sections 5.27.26 and 5.49.15)
:    A number between 0.0 and 100.0 inclusive that states the confidence of the tool or its maintainer that a result is a true positive,
     inherited by a result from its rule in the same way.

`suppression.justificationType` (section 5.35.7)
:    One of `FixDeferred`, `NotForRelease`, `RiskAccepted`, `ToolNoise`, and `VulnerabilityNotFeasible`,
     so that the reason for a suppression can be processed without parsing the free-text `justification`.

`sarifLog.guid` (section 5.13.6)
:    A GUID that identifies a log as a bundle of runs, for example while it passes through a results processing pipeline.

`notification.relatedLocations` (section 5.58.10)
:    Locations relevant to understanding a notification, distinguished from the locations its condition applies to.

> Editor's note: SARIF 2.2 CSD01 lists neither `securitySeverity` nor `precision` in its section 4.2.
> Its schema has no `justificationType` property in the `suppression` object,
> and it describes the new `$.guid` as "identifier for the external property file".
