# Postman-to-OpenAPI Handoff Playbook

Standardize how we convert collaboration collections into production-grade OpenAPI specs.

## Pipeline
1. **Export:** Pull the latest Postman collection (v2.1) with environment variables scrubbed.
2. **Normalize:** Run conversion tool (Postman CLI or `postman-to-openapi`) with naming conventions enforced (kebab-case paths, camelCase schemas).
3. **Enrich:** Add missing metadata (servers, tags, contact, license, x-internal fields) and security schemes.
4. **Validate:** Use Spectral/IBM OpenAPI validator; block on errors.
5. **Diff:** Compare against prior OpenAPI release using `oasdiff`; document breaking vs additive changes.
6. **Publish:** Commit to `api/contracts/` repo, trigger CI to rebuild docs + SDKs.

## Roles & SLAs
- Collection owner responds to reviewer comments within 2 business days.
- Contract owner merges once validation + governance checklist succeed.
- Portal owner redeploys docs within 1 business day of merge.

## Automation hooks
- GitHub Actions workflow to run conversion + validation per PR.
- Slack/Teams notification on failure with log attachments.
- Artifact storage (S3/Azure Blob) for signed OpenAPI bundles.

## Backups & rollback
- Keep the last three release candidates zipped with checksum + manifest.
- If conversion introduces regressions, revert to prior spec and open an incident referencing this playbook.

This workflow ensures Postman remains a collaborative workspace while OpenAPI stays the authoritative contract.
