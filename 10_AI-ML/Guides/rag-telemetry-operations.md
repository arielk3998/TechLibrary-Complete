# RAG Telemetry & Drift Operations

This playbook instruments RAG stacks so retrieval quality regressions are caught before they hit production.

## Required signals
- **Retriever metrics:** hit rate, MRR@K, and context token count per query. Emit to Prometheus with tenant labels.
- **Generator metrics:** hallucination probability, citation coverage, and refusal rate from evaluator models.
- **Grounding metadata:** document IDs + versions included in each answer for downstream audit.

## Drift detection
| Detector | Source | Trigger |
| --- | --- | --- |
| Embedding drift | Cosine distance between weekly centroid snapshots | Distance > 0.15 relative to baseline |
| Corpus freshness | Data ingestion watermark vs now | Staleness > 24h for critical collections |
| Retrieval anomalies | Z-score on hit/miss counts per topic | |Z| > 3 for two consecutive windows |

## Incident response
1. Freeze ingestion + model deployments for impacted tenant.
2. Re-run controlled evals (`rag-evaluation-playbook.md`) using the last known good index.
3. Roll back to previous vector store snapshot if drift confirmed; document RCA in incident tracker.

## Operational hygiene
- Store vector snapshots with immutable retention + checksum to allow deterministic rollback.
- Rotate retriever API keys quarterly and enforce least privilege on storage containers.
- Feed telemetry into `pgvector-ops-runbook.md` for capacity alarms and reindex schedules.
