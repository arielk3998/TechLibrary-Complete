# Format Integrity CI Pipeline

Automate verification of ingested media/documents before they enter shared libraries.

## Workflow summary
1. **Trigger** on pull request or new upload event.
2. **Static checks**: run `mediainfo`, `exiftool`, and `qpdf --check` to confirm headers, duration, encryption flags.
3. **Accessibility gates**: ensure caption tracks (WebVTT/IMSC) exist for video, alternate text for images, and tagged PDF metadata (PDF/UA-1 ready).
4. **Security sweeps**: execute ClamAV, `oletools` (for Office), and sandbox extraction for archives (.zip, .7z) to guard against embedded malware.
5. **Compliance tagging**: attach retention class and geographic residency labels per `digital-records-retention-matrix.md`.
6. **Promotion**: publish artifact plus signed manifest to durable storage only if all checks pass.

## Implementation notes
- GitHub Actions example: reusable workflow calling PowerShell script that wraps FFmpeg/qpdf.
- Store validation evidence (JSON) in `_META/reports/format-integrity/` with SHA-256 of each binary.
- Fail-fast on corrupted checksums; mark PR with `needs-format-fix` label.

## Metrics
- Track mean validation duration (<6 min), failure rate (<5%), and backlog age for remediation (<2 days).
