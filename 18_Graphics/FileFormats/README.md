# File Formats & Media Domain

Use this domain to design, govern, and troubleshoot how we store and interchange binary assets (images, audio/video, office docs, archival bundles, structured payloads).

## What lives here
- Selection guides that compare codecs and container capabilities (latency, fidelity, licensing, accessibility).
- Runbooks for ingest pipelines, archival packaging, checksum governance, and legal retention.
- Security and compliance controls for sanitizing untrusted payloads, hardening PDFs, and shipping SBOMs for media bundles.
- Monitoring patterns to detect bit rot, corruption, or downstream incompatibility.
- Automation workflows for format migrations (e.g., JPEG → AVIF, CSV → Parquet) and bulk metadata extraction.

## Folder map
- `Guides/` — Strategy docs and capability matrices for choosing image/audio/video/structured formats.
- `Operations/` — Day-2 procedures for archives, ingestion, and normalization.
- `Security/` — Sanitization guidance, PDF hardening, content-disarm tooling.
- `Compliance/` — Retention rules, legal hold workflows, and digital signature policy.
- `Metadata/` — Schema governance, EXIF/IPTC/ID3 standardization.
- `Conversion/` — Pipelines for transcoding and lossless/lossy migrations.
- `Monitoring/` — Bit-rot detection, checksum audits, and sample validation plans.
- `Accessibility/` — Captioning, subtitles, alt-text alignment across formats.
- `Automation/` — Backfill/migration automation patterns and scheduling tips.

## Contribution expectations
1. Describe the production problem first (e.g., "images need <200 KB with alpha"), then outline format recommendations.
2. Every checklist must cite the upstream spec or standard (W3C, ISO, SMPTE, ECMA) or the vendor doc it came from.
3. Provide reference commands for at least two toolchains (e.g., FFmpeg + AWS MediaConvert) whenever automation is discussed.
4. Capture measurable acceptance criteria (bitrate target, checksum coverage %, legal retention window).
5. Update `ResourceIndex.md` after adding/editing any file so automation can inventory the domain.
