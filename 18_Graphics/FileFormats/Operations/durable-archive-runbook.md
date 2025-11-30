# Durable Archive Runbook

Protect master assets for 10+ years with layered storage and integrity checks.

## Prerequisites
- BagIt-compliant payload structure (`bagit.txt`, `manifest-sha256.txt`).
- Offline checksum manifest stored separately (Hashicorp Vault or Glacier Deep Archive metadata).
- Replication targets: on-prem object store + cloud bucket (AWS S3 Glacier Deep Archive or Azure Archive) with immutability locks.

## Procedure
1. **Package assets**
   - Normalize to archival formats (TIFF 16-bit, WAV/PCM, ProRes 422 HQ, PDF/A-2b).
   - Generate BagIt manifests using `bagit.py --contact-name`.
2. **Verify checksums**
   - Run `bagit.py --validate`.
   - Record SHA256 + file size in `inventory.csv` for downstream cataloging.
3. **Encrypt & upload**
   - Use client-side encryption (age, AWS KMS) before uploading to cold storage.
   - Enable object lock (`RetentionMode=COMPLIANCE`) for regulatory datasets.
4. **Replicate + register**
   - Copy to secondary region/bucket; confirm replication jobs succeeded.
   - Update archive catalog (Glacier vault inventory or internal database) with location + retention policy.
5. **Annual drills**
   - Sample 1% of archives, retrieve, verify checksums, and document results.

## Incident response
- If checksum mismatch occurs, pull from redundant copy, re-run packaging, investigate storage logs for corruption.
- Report to Records Management + Security if both copies fail verification.

References
- BagIt File Packaging Format (RFC 8493)
- PDF/A-2 (ISO 19005-2)
- NARA Digital Preservation Guidelines: https://www.archives.gov/preservation/digital-preservation
