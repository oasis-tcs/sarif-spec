# Delivery Items

This folder holds the versioned delivery items built from the sources in `edit/` by `make release`.

| File                                         | Description                                             |
|:---------------------------------------------|:--------------------------------------------------------|
| `whats-new-sarif-v2.2-draft.md`            | GFM+ formatted prose                                    |
| `whats-new-sarif-v2.2-draft.html`          | Standalone HTML, post-processed by `nide inject`        |
| `whats-new-sarif-v2.2-draft.pdf`           | PDF compiled via typst                                  |
| `whats-new-sarif-v2.2-draft.typ`           | Typst source produced by pandoc                         |
| `whats-new-sarif-v2.2-draft.ir.json`       | nide internal representation of the assembled sources   |
| `whats-new-sarif-v2.2-draft.pdf.sha256`    | SHA-256 checksum of the PDF                             |
| `whats-new-sarif-v2.2-draft.pdf.blake3`    | BLAKE3 checksum of the PDF (when `b3sum` is available)  |
| `whats-new-sarif-v2.2-draft.manifest.json` | nide manifest: hashes of sources, outputs, toolchain    |
| `style/`                                     | Stylesheets of the HTML channel (see `style/README.md`) |
