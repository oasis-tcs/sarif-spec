# Test

`derive_tables.py` derives appendix D "Change Tables" (`prose/edit/src/change-tables.md`) and checks it, without network access:

1. It walks the SARIF 2.1.0 Errata 01 and SARIF 2.2 schemas in `referenced_schema/` and compares every element by path:
   type, reference, enum, const, pattern, format, limits, uniqueness, default, closedness, and whether it is required.
   Definitions are compared by name, whether a schema calls them `definitions` (draft-04) or `$defs` (2020-12);
   constraints moved into a shared definition are reported as such. Titles and descriptions are not compared.
2. Every element of SARIF 2.1.0 that SARIF 2.2 no longer has needs an entry in `replacements.json` (none so far).
3. It renders the comparison of the prose stored in `section-comparison.json`.

Run it from any directory with Python 3.10 or later and no further packages:

    python test/derive_tables.py            # check: exit 1 if the tables are stale or a successor entry is missing
    python test/derive_tables.py --write    # write the tables

`--refresh-sections HTML` compares the prose again and rewrites `section-comparison.json`.
HTML is the published complete HTML of SARIF 2.1.0 Errata 01
(<https://docs.oasis-open.org/sarif/sarif/v2.1.0/errata01/os/sarif-v2.1.0-errata01-os-complete.html>);
the SARIF 2.2 prose is read from git tag `sarif-2.2-csd-01-20261009`, so the option needs git and this repository.
The comparison records the SHA-256 of the HTML it used.

How the prose is compared: sections are matched by the path of their titles within their chapter, else by text (similarity 0.6 or more);
words are compared after section numbers, markup, citation brackets, typographic quotes, bullets, and example numbering are set aside.
A changed section is listed when more than 5 % of its words changed.
