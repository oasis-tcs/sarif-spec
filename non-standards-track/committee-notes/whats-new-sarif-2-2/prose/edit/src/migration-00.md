# Migration{#migration}

## Producers{#migration-producers}

- Write `version` `2.2` and the `$schema` of SARIF 2.2, in logs and in external property files.
- Use `securitySeverity` and `precision` on rules, and on results where a result differs from its rule.
- Give suppressions a `justificationType` and logs a stable `guid` where a downstream process benefits.
- Keep property names in the case the specification defines.
- Follow section 7 of SARIF 2.2 for content that consumers render.

## Consumers{#migration-consumers}

- Accept both versions: a SARIF 2.1.0 log is a SARIF 2.2 log apart from `version` and `$schema`.
- Expect the new properties and values; treat unknown values of open sets such as `threadFlowLocation.kinds` as the specification allows.
- Inherit `securitySeverity` and `precision` from the rule where a result does not state them.
- Render messages as section 7 of SARIF 2.2 requires: no unsanitized HTML, no actionable links that are not known to be safe.

## Converting Logs{#migration-conversion}

A SARIF 2.1.0 log becomes a SARIF 2.2 log by changing `version` and `$schema`.
Producers can add the new properties afterwards where they hold the data.
