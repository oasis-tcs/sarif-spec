# Safety, Security, and Data Protection{#security-changes}

SARIF 2.2 adds section 7 "Safety, Security and Data Protection".
It requires that the safety, security, and data protection requirements of the context in which SARIF is used are enforced
by SARIF implementations and processes, repeats the security considerations of JSON, and states rules for content rendered to people:

- producers should not emit HTML in messages and put code or other executable content in Markdown code blocks or code spans,
- consumers use a Markdown processor hardened against deeply nested markup,
- consumers disable HTML processing or sanitize the resulting HTML, and
- consumers remove the actions of links or keep only links known to be safe.

It also points to data that can leave its intended scope, for example through external property file references
or artifact locations outside the analyzed directory tree.
