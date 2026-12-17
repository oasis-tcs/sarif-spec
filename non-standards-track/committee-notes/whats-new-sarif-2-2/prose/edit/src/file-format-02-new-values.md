## New Values{#new-values}

`artifact.roles` (section 5.24.6)
:    `scannedFile` is new.
     The SARIF 2.2 schema also lists `conversionSource`, `externalPropertyFile`, and `repositoryRoot`,
     which the prose of SARIF 2.1.0 defined but its schema did not allow.

`run.columnKind` (section 5.14.27)
:    `bytes` is new: column numbers count bytes from the start of the line.

`threadFlowLocation.kinds` (section 5.38.8)
:    New well-known kinds describe exceptions (`throw`, `catch`, `unwind`), non-local jumps (`setjmp`, `longjmp`),
     and the flow of secrets and undefined data (`sensitive`, `expose`, `uninitialized`).

Sample `sourceLanguage` values (Appendix 9)
:    `algol68`, `assembler`, `sarif`, `systemverilog`, and `zig` are new.

> Editor's note: the SARIF 2.2 CSD01 schema does not yet allow `bytes` for `columnKind`,
> and the description of `threadFlowLocation.kinds` in the schema does not name the new kinds.
