# Data Platforms & Persistence

_Last updated: 2025-11-28_

## Scope
This domain spans relational engines (PostgreSQL, SQLite), analytical warehouses, streaming persistence, caching tiers, and serialization formats stored under `07_Databases`, `19_DataEngineering`, and `20_Data`. Use these folders to design schemas, tune performance, and reason about durability/SLA trade-offs.

## Core Responsibilities
| Topic | What you must document | References |
| --- | --- | --- |
| Relational Databases | Schema design, indexing strategies, vacuum/maintenance cycles, query planning | `07_Databases/PostgreSQL`, `07_Databases/SQLite` |
| Data Engineering | ETL/ELT pipelines, change data capture, stream processing, lakehouse patterns | `19_DataEngineering` |
| Serialization & Formats | JSON/Parquet/Avro/CSV patterns, contracts, validation | `20_Data/Formats`, `05_Data/Serialization` |
| Caching & Replication | Redis, read replicas, sharding policies, failover procedures | `20_Data/Caching`, `07_Databases/Guides` |
| Governance | Backup/restore drills, migration playbooks, data classification, compliance | `_META/reports`, `21_Workflow/Incident` |

## Getting Started
1. **Pick the topology** (single region, multi-region, data lake, streaming) and outline SLAs + RPO/RTO targets.
2. **Design schemas** using normalization guidelines and performance cheatsheets from PostgreSQL/SQLite docs mirrored locally.
3. **Automate migrations** (Alembic, Liquibase, Prisma) and store them with infrastructure-as-code; include rollback plans.
4. **Instrument health** with pg_stat_statements, autovacuum dashboards, and SQLite pragma checks; export to Prometheus via exporters referenced in `08_DevOps/Monitoring`.
5. **Secure data** by applying least-privilege roles, encryption at rest/in transit, masking policies, and auditing requirements.

## Resource Highlights
- PostgreSQL tuning suite (performance tips, autovacuum, partitioning, EXPLAIN guides).
- SQLite internals (transactions, WAL, FTS5, query planner) for embedded workloads.
- Data engineering references (Kafka design, Spark/Flink docs) inside `19_DataEngineering` and `20_Data`.
- Serialization best practices and anti-patterns once `_MATRIX/COVERAGE_STATUS.json` shows resource quota met.

## Contribution Checklist
- Update `_META/RESOURCE_MANIFEST.json` when mirroring new docs; include checksum + verification cadence.
- Add entries to `ArchiveIndex.md` when deprecating a resource (e.g., Postgres 15 docs replaced by 16).
- Refresh `ResourceIndex.md` using `_Tools/automation/generate-resource-index.ps1` after major imports.
- Run `_Tools/automation/validate-matrices.ps1` → coverage update to keep telemetry accurate.

## Outstanding Work to Reach 100%
- Add data engineering quick-starts (batch, streaming, CDC) with architecture diagrams.
- Mirror serialization references for Parquet/Avro/Protobuf and document schema evolution strategy.
- Provide at least one cache layer playbook (Redis/KeyDB) with failover instructions.
- Capture backup, restore, and chaos test procedures along with evidence of last successful drill.
