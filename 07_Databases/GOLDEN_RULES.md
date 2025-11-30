# Data Domain Golden Rules

1. **Every write path has a rollback:** migrations, schema changes, and ETL jobs ship with downgrade scripts and snapshot checkpoints.
2. **Backups are worthless if untested:** perform automated restore drills (point-in-time + full) and record evidence in `_META/validation/`.
3. **Schema contracts are explicit:** version API payloads and serialization formats (Avro/Protobuf) with compatibility notes; never deploy breaking changes without consumers signed off.
4. **Index with intent:** document why each index exists, monitor bloat, and remove unused structures backed by pg_stat_statements or SQLite analysis.
5. **Plan for data growth:** partition large tables, set autovacuum thresholds, and size WAL/archive logs for peak traffic.
6. **Protect sensitive data:** classify tables, enable encryption (at rest + in transit), and enforce least-privilege roles with auditing turned on.
7. **Observability is mandatory:** expose replication lag, checkpoint duration, cache hit rates, and query latency; tie alerts to SLOs defined with product owners.
8. **Data pipelines are idempotent:** retries must not duplicate rows; use checkpoints, watermarking, and dedupe windows.
9. **Cache invalidation is deliberate:** use explicit TTLs and invalidation hooks; never rely on `FLUSHALL` except in emergencies with runbook approval.
