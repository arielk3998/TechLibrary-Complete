# API Reference Governance Checklist

Apply this checklist before publishing or updating OpenAPI/AsyncAPI references.

## Source of truth
- [ ] Schema stored in version control with semantic tags.
- [ ] Breaking changes follow the published deprecation policy.
- [ ] Contract tests cover new/changed endpoints.

## Documentation quality
- [ ] Each endpoint includes purpose, auth requirements, and idempotency notes.
- [ ] Parameters documented with types, formats, defaults, and validation ranges.
- [ ] Response payloads include success + error schemas and example values.
- [ ] Webhooks list retry/timeout expectations.

## SDK + snippet sync
- [ ] Auto-generated SDKs rebuilt and smoke-tested.
- [ ] Code samples updated for top languages.
- [ ] Postman/Insomnia collections refreshed.

## Compliance & observability
- [ ] PII fields flagged, masking instructions provided.
- [ ] Rate limits and pagination semantics documented.
- [ ] Traceability: link endpoint to service owner and on-call alias.

## Publishing
- [ ] Signed artifacts (OpenAPI JSON/YAML) produced and checksummed.
- [ ] Portal navigation + changelog updated.
- [ ] Broadcast sent to API consumers (email, RSS, status page).

Attach the completed checklist to the release ticket or PR for audit trails.
