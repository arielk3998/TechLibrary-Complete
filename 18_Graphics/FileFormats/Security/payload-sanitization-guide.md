# Payload Sanitization Guide

Treat every uploaded media/file as hostile until proven safe.

## Threat model
- Embedded scripts/macros (PDF, Office), malformed headers (TIFF, MP4), steganography, and deserialization attacks via metadata.

## Controls
1. **Content disarm & reconstruction (CDR)**
   - Strip active content (JavaScript, SWF) using `qpdf --qdf --object-streams=generate` for PDFs.
   - Convert Office docs to PDF/A using LibreOffice headless mode when macros not allowed.
2. **Antivirus & sandboxing**
   - Scan with ClamAV + vendor scanner; run suspicious files through Cuckoo Sandbox.
3. **Format validation**
   - Use `mediainfo`, `ffprobe`, `exiftool -validate` to confirm structure matches spec.
   - Reject files with truncated atoms, unknown boxes, or conflicting bit depths.
4. **Metadata scrubbing**
   - ExifTool `-all= -tagsfromfile @ -DateTimeOriginal -CreateDate -Model` to keep only whitelisted tags.
5. **Quota enforcement**
   - Enforce max resolution/bitrate/attachment size; drop files exceeding policy to avoid DoS vectors.

## Logging
- Record scanner results, hash, client ID, and decision (allow/quarantine) for 1 year minimum.

## Escalation
- If scanners disagree or format verification fails repeatedly, quarantine asset and notify Security Operations.

References
- NIST SP 800-167 Guidance on Trusted File Formats
- ISO/IEC 15444-1 (JPEG2000) and ISO/IEC 23008 (MPEG-H HEVC) for structural validation cues.
