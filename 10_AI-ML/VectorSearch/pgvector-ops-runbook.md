# pgvector Operations Runbook

**Source of truth:** https://supabase.com/docs/guides/database/extensions/pgvector

## Provisioning
- Enable the `pgvector` extension and confirm version compatibility with Postgres.
- Choose distance metric per workload (cosine, inner product, L2).
- Set appropriate dimensions to match embedding model output.

## Indexing
- Use `ivfflat` with `lists = 4 * sqrt(rows)` as a starting heuristic.
- Reindex after bulk loads; gather stats to keep planner estimates accurate.
- Store embedding norms when using cosine similarity to speed queries.

## Query tuning
- Combine metadata filters (`WHERE tenant_id = ...`) with vector search using `ORDER BY embedding <=> query_embedding LIMIT K`.
- Materialize frequently accessed filters into partitioned tables if needed.
- Monitor `shared_buffers`, `work_mem`, and autovacuum to avoid bloated indexes.

## Maintenance
- Schedule periodic vacuum/analyze on vector tables.
- Snapshot indexes to object storage for DR.
- Track recall/latency across versions; adjust `lists` and `probes` accordingly.
