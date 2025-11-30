# Schema Governance Playbook

Consistent metadata unlocks discoverability, legal defensibility, and automation.

## Operating model
- **Stewards**: Assign owners per schema (Media, Accessibility, Rights). They approve changes via pull requests.
- **Versioning**: Semantic version numbers (MAJOR.MINOR.PATCH) stored in `schema.json` header.
- **Registry**: Publish JSON Schemas + example payloads in `18_Graphics/FileFormats/Metadata/schemas/` and expose via API Gateway.

## Change workflow
1. Submit proposal with use case, sample payloads, and migration plan.
2. Run automated validation (AJV, Spectral) plus linting for naming conventions.
3. Provide backward-compat guidance (new optional fields vs. breaking changes).
4. Update documentation (Redoc/Stoplight) and notify integrators.

## Quality gates
- Enforce snake_case for keys, ISO 8601 for timestamps, IETF language tags.
- All enum additions must cite upstream authority (ISO 639-1 for language, IPTC for categories).
- Require JSON Schema `description` for every field; missing docs fail the build.

## Tooling
- AJV: https://ajv.js.org/
- Spectral linter: https://github.com/stoplightio/spectral
- IPTC Photo Metadata Standards: https://iptc.org/standards/photo-metadata/

## Audit & observability
- Emit schema usage metrics (fields, versions) to BigQuery for drift detection.
- Quarterly review to deprecate unused fields; migrate clients before removal.
