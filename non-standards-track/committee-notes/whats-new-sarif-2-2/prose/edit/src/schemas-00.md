# Schemas{#schema-changes}

Both schemas of SARIF 2.2 use JSON Schema 2020-12.
The SARIF schema of SARIF 2.1.0 used JSON Schema draft-04, the external property file schema already 2020-12.
In consequence, definitions are held in `$defs` instead of `definitions`, and references point there.

Beyond the new properties and values of section [sec](#file-format-changes):

- The constraints of GUID-valued properties and of the `language` properties are held once, in the definitions `guid` and `language`,
  and referenced; the constraints themselves are unchanged.
- `version` takes the single value `2.2`, in a SARIF log and in an external property file.
- The external property file schema refers to the SARIF schema of the same version.

Appendices [sec](#sarif-schema-changes) and [sec](#external-schema-changes) list every new and changed element.

> Editor's note: section 4.2 of SARIF 2.2 CSD01 does not mention the change of the schema dialect.
