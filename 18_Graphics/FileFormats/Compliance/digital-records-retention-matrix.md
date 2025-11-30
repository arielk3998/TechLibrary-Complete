# Digital Records Retention Matrix

Map regulatory requirements to concrete media formats and storage tiers.

| Record Type | Regulation | Format | Minimum Retention | Storage Tier |
| --- | --- | --- | --- | --- |
| Financial statements | SOX, SEC 17a-4 | PDF/A-2b + CSV exports | 7 years | Warm object storage + immutable backup |
| Healthcare imaging | HIPAA, FDA 21 CFR Part 11 | DICOM + JPEG2000 lossless | Patient lifetime + 6 years | Encrypted archive with audit trails |
| Government contracts | FAR 4.7 | PDF/A + BagIt package | 6 years | Glacier Deep Archive with legal hold |
| Accessibility assets | ADA, WCAG 2.2 | WebVTT/SRT + audio descriptions (MP3) | Lifetime of base media | Hot storage + CDN |
| Source data for ML | EU AI Act draft | Parquet + metadata manifest | Model lifetime + 10 years | Tiered object store with SBOM |

## Controls
- Attach retention metadata (`records_policy.json`) to each package.
- Use object lock (WORM) and maintain deletion workflows requiring Legal approval.
- Automate disposition reports with AWS S3 Inventory + Athena queries.

References
- SEC 17a-4(f) requirements for WORM storage
- NARA Capstone guidance for email/records
- EU AI Act Article 12 (data and data governance)
