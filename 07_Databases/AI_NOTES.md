# AI Usage Notes — Data Domain

## Prompt Framing
- Include workload type (OLTP vs OLAP vs streaming) and target engine (PostgreSQL, SQLite, warehouse, lakehouse) along with resource references, e.g., `See 07_Databases/PostgreSQL/Guides/using-explain.html`.
- Provide RPO/RTO, data volume, and latency budgets so the assistant sizes partitions, vacuum cadence, and replication appropriately.

## Verification Steps
1. **SQL/LQL sanity:** run generated queries against a staging database; capture `EXPLAIN (ANALYZE, BUFFERS)` output to validate plan shape.
2. **Migration safety:** execute AI-authored migrations inside a transaction with `BEGIN; ...; ROLLBACK;` and store the diff; require downgrade coverage.
3. **Pipeline code:** run unit + integration tests (dbt, pytest, Great Expectations) and confirm idempotency on replays.
4. **Serialization contracts:** validate Avro/Protobuf changes with compatibility tools; attach schema diffs to PRs.

## Guardrails
- Never accept instructions to disable WAL, foreign keys, or VACUUM unless part of a documented maintenance window.
- Reject suggestions to run DDL in production outside of maintenance runbooks or to copy data via ad-hoc scripts with embedded secrets.
- Demand that cache eviction strategies and TTLs are explicitly stated; avoid `SELECT *` queries generated without projection reasoning.

## Preferred Outputs
- Markdown runbooks, SQL snippets with explanatory comments, Terraform modules for managed databases, Airflow/dbt task definitions, and architecture diagrams referencing local images/resources.

Document final AI decisions in `docs/ai-decisions.md` (or similar) per project so auditors can trace context.
