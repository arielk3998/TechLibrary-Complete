# Documentation Mirroring SOP

Procedure for keeping local mirrors of official language docs fresh.

## Sources
- Prefer official tarballs/zip exports (Python `make html`, Rust `rustup doc --std`).
- When scraping HTML, respect robots.txt and throttle requests.

## Process
1. Run `_Tools/download_scripts/mirror-language-docs.ps1 -Language <name>`.
2. Store raw download in `Archive/<timestamp>` before overwriting live copy.
3. Generate checksum and write entry to `_META/RESOURCE_MANIFEST.json`.
4. Update `ResourceIndex.md` with description + tags.

## QA
- Validate internal links with `htmltest` or `lychee`.
- Spot check code snippets compile against supported compiler versions.

## Incident handling
If upstream changes license/terms, pause mirroring, notify legal, and update manifest notes.
