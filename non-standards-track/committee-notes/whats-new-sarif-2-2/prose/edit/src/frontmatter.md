
![](https://docs.oasis-open.org/templates/OASISLogo-v3.0.png)

# What's New in SARIF Version 2.2

## Committee Note Draft 01

## 16 December 2026

#### This stage
<https://docs.oasis-open.org/sarif/whats-new-sarif/v2.2/cnd01/whats-new-sarif-v2.2-cnd01.md> (Authoritative) \
<https://docs.oasis-open.org/sarif/whats-new-sarif/v2.2/cnd01/whats-new-sarif-v2.2-cnd01.html> \
<https://docs.oasis-open.org/sarif/whats-new-sarif/v2.2/cnd01/whats-new-sarif-v2.2-cnd01.pdf>

#### Previous stage
N/A

#### Latest stage
<https://docs.oasis-open.org/sarif/whats-new-sarif/v2.2/whats-new-sarif-v2.2.md> (Authoritative) \
<https://docs.oasis-open.org/sarif/whats-new-sarif/v2.2/whats-new-sarif-v2.2.html> \
<https://docs.oasis-open.org/sarif/whats-new-sarif/v2.2/whats-new-sarif-v2.2.pdf>

#### Technical Committee
[OASIS Static Analysis Results Interchange Format (SARIF) TC](https://www.oasis-open.org/committees/sarif/)

#### Chairs
Aditya Sharad (adityasharad@github.com), Microsoft Corporation \
Stefan Hagen (stefan@hagen.link), [Individual](https://stefan-hagen.website/)

#### Editor
Stefan Hagen (stefan@hagen.link), [Individual](https://stefan-hagen.website/)

#### Related work
This document is related to:

- _Static Analysis Results Interchange Format (SARIF) Version 2.1.0 Plus Errata 01_. Edited by Michael C. Fanning and Laurence J. Golding. 28 August 2023. OASIS Standard incorporating Approved Errata. <https://docs.oasis-open.org/sarif/sarif/v2.1.0/errata01/os/sarif-v2.1.0-errata01-os-complete.html>. Latest stage: <https://docs.oasis-open.org/sarif/sarif/v2.1.0/sarif-v2.1.0.html>.
- _Static Analysis Results Interchange Format (SARIF) Version 2.2_. Edited by Michael Fanning and Stefan Hagen. 09 October 2026. OASIS Committee Specification Draft 01. <https://docs.oasis-open.org/sarif/sarif/v2.2/csd01/sarif-v2.2-csd01.html>. Latest stage: <https://docs.oasis-open.org/sarif/sarif/v2.2/sarif-v2.2.html>.

#### Abstract
This document describes the changes between _Static Analysis Results Interchange Format (SARIF) Version 2.1.0 Plus Errata 01_
and _Static Analysis Results Interchange Format (SARIF) Version 2.2_: new properties and values, clarified rules, the schemas,
the new section on safety, security, and data protection, and the structure of the specification.
It gives an overview for readers who know SARIF 2.1.0, guidance for producers and consumers,
and tables that compare the schemas element by element and the prose section by section.

#### Status
This is a Non-Standards Track Work Product. The patent provisions of the OASIS IPR Policy do not apply.

This document was last revised or approved by the OASIS Static Analysis Results Interchange Format (SARIF) TC on the above date. The level of approval is also listed above. Check the "Latest stage" location noted above for possible later revisions of this document. Any other numbered Versions and other technical work produced by the Technical Committee (TC) are listed at <https://www.oasis-open.org/committees/tc_home.php?wg_abbrev=sarif#technical>.

TC members should send comments on this document to the TC's email list. Others should send comments to the TC's public comment list, after subscribing to it by following the instructions at the "Send A Comment" button on the TC's web page at <https://www.oasis-open.org/committees/sarif/>.

#### Citation format
When referencing this document the following citation format should be used:

**[What's-New-SARIF-v2.2]**

_What's New in SARIF Version 2.2_. Edited by Stefan Hagen. 16 December 2026. OASIS Committee Note Draft 01. <https://docs.oasis-open.org/sarif/whats-new-sarif/v2.2/cnd01/whats-new-sarif-v2.2-cnd01.html>. Latest stage: <https://docs.oasis-open.org/sarif/whats-new-sarif/v2.2/whats-new-sarif-v2.2.html>.

---

## Notices

Copyright © OASIS Open 2026. All Rights Reserved.

All capitalized terms in the following text have the meanings assigned to them in the OASIS Intellectual Property Rights Policy (the "OASIS IPR Policy"). The full [Policy](https://www.oasis-open.org/policies-guidelines/ipr/) may be found at the OASIS website.

This document and translations of it may be copied and furnished to others, and derivative works that comment on or otherwise explain it or assist in its implementation may be prepared, copied, published, and distributed, in whole or in part, without restriction of any kind, provided that the above copyright notice and this section are included on all such copies and derivative works. However, this document itself may not be modified in any way, including by removing the copyright notice or references to OASIS, except as needed for the purpose of developing any document or deliverable produced by an OASIS Technical Committee (in which case the rules applicable to copyrights, as set forth in the OASIS IPR Policy, must be followed) or as required to translate it into languages other than English.

The limited permissions granted above are perpetual and will not be revoked by OASIS or its successors or assigns.

This document and the information contained herein is provided on an "AS IS" basis and OASIS DISCLAIMS ALL WARRANTIES, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO ANY WARRANTY THAT THE USE OF THE INFORMATION HEREIN WILL NOT INFRINGE ANY OWNERSHIP RIGHTS OR ANY IMPLIED WARRANTIES OF MERCHANTABILITY OR FITNESS FOR A PARTICULAR PURPOSE.

The name "OASIS" is a trademark of [OASIS](https://www.oasis-open.org/), the owner and developer of this document, and should be used only to refer to the organization and its official outputs. OASIS welcomes reference to, and implementation and use of, documents, while reserving the right to enforce its marks against misleading uses. Please see <https://www.oasis-open.org/policies-guidelines/trademark/> for above guidance.
