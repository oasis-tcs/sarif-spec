## Clarified Rules{#clarified-rules}

Case of property names (section 5.1)
:    Property names are case sensitive, as in JSON; names that differ only in case are different names.
     A SARIF file should not contain variations of required property names that differ only in case.

GUID-valued strings (section 5.5.3)
:    Equal GUIDs on the root objects of two SARIF files state that their content is the same, different GUIDs that the files differ.
     Hashing the text is not a reliable test, as line endings differ between copies.

Messages with embedded links (section 5.11.6)
:    The rules for escaping square brackets and for link destinations that contain parentheses are stated with examples.
     `multiformatMessageString.text` can contain embedded links (section 5.12.3).

Computation of `result.level` (section 5.27.10)
:    The algorithm is corrected: a `level` present on the result applies regardless of the rule metadata.

The location owner (section 3.2.4)
:    The notation `theLocationOwner` names the `result` or `notification` object whose `locations` contain a location,
     so that the rules for locations apply to both kinds of objects.

Other sections
:    Examples of expiry dates are added (section 5.9), and examples in sections such as 5.33.7 (`logicalLocation.kind`)
     and Appendix 10.4 (comprehensive SARIF file) are corrected.
