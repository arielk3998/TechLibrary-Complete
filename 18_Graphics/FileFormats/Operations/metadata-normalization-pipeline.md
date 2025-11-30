# Metadata Normalization Pipeline

Standardize EXIF/IPTC/XMP and media sidecars before assets enter downstream systems.

## Goals
- Eliminate sensitive attributes (GPS, serial numbers) unless explicitly required.
- Harmonize field names across cameras/apps; map to internal schema versioned in Git.

## Pipeline stages
1. **Ingest**
   - Accept uploads into isolated S3 bucket with Object Lambda antivirus scan.
   - Run ExifTool in read-only mode to extract all metadata.
2. **Normalization**
   - Apply mapping file (`metadata-schema.yaml`) to rename and coerce data types.
   - Strip or hash disallowed fields per privacy catalog (GDPR/CCPA flags).
   - Derive additional fields (dominant color, duration, language) and store as JSON sidecar.
3. **Validation**
   - Validate against JSON Schema; fail the job if mandatory tags missing (creator, rights, language, license).
   - Use Apache Tika for document formats (PDF, DOCX) to cross-check metadata consistency.
4. **Write-back**
   - Embed sanitized metadata with ExifTool `-overwrite_original -P` for images/audio.
   - Store JSON sidecar in same folder for formats that forbid rewriting (video, encrypted docs).
5. **Audit trail**
   - Log transformations, field drops, and checksum before/after into BigQuery table `media_metadata_audit`.

## Tooling
- ExifTool: https://exiftool.org/
- Apache Tika: https://tika.apache.org/
- JSON Schema validation: https://json-schema.org/

## Runbook triggers
- If schema validation fails >2% per day, halt ingest, revert to last good mapping, and alert Media Platform on-call.
- Regenerate mappings when upstream teams add new fields—capture change via pull request.
