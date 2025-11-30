# Vector Index Hardening Checklist

Run this checklist before promoting any new ANN index to production.

## Access & isolation
- Enforce TLS + mutual auth on every query endpoint; block direct internet access.
- Separate read/write roles; ingestion accounts must not serve user traffic.
- Enable row-level security or namespace filters per tenant.

## Data hygiene
- Strip secrets and PII prior to embedding creation; maintain irreversible hashing for identifiers.
- Track provenance for every chunk (source doc, version, retention date) to support GDPR/DSR workflows.
- Schedule automated deletes for expired content and verify with sampling jobs.

## Performance & resilience
- Target recall ≥0.97 on benchmark set using `llm-evaluation-slice-matrix.md` queries.
- Test failover by replaying 15 minutes of traffic against the standby cluster.
- Monitor saturation: alert at 70% memory or 60% CPU to re-shard ahead of impact.

## Change management
- Store index build manifests (commit SHA, embedding model, dimensions) next to artifacts.
- Require dual approval (ML + security) for index rebuilds and runtime parameter changes.
- Update `pgvector-ops-runbook.md` with new shard IDs, retention plans, and rollback commands.
