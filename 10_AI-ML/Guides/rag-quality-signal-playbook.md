# RAG Quality Signal Playbook

Use this playbook to prove retrieval-augmented generation (RAG) systems stay grounded, fresh, and cost-efficient.

## Golden metrics
| Metric | Goal | Capture Method |
| --- | --- | --- |
| Citation Accuracy | ≥ 95% of answers cite the same document chunks returned by the retriever. | Compare response citations with retriever IDs; flag mismatches. |
| Context Utilization | 60–85% of supplied context tokens are referenced in the answer. | Token overlap analysis using embeddings or cosine similarity. |
| Grounded Answer Rate | ≥ 98% of answers reference at least one authoritative source. | LLM-grade with structured rubric; escalate <98%. |
| Latency (p95) | ≤ 2x baseline search latency. | Central tracing + histogram alerts. |
| Cost / Call | Within budget from `context-window-budgeting-guide.md`. | Token accounting per pipeline step. |

## Evaluation cadence
1. **Daily smoke tests:** Replay the last 20 production prompts through the offline harness; log deltas.
2. **Weekly regression suite:** Run the curated benchmark set aligned to `Guides/llm-evaluation-slice-matrix.md` slices (Safety, Grounding, Compliance).
3. **Release gating:** Prior to shipping new retriever/model versions, run full-stack evaluations plus drift detection on embeddings.

## Alert thresholds
- Trigger paging if citation accuracy falls below 93% for 3 consecutive runs.
- Create incident ticket if grounded answer rate drops under 97% or hallucination count spikes by >25% week-over-week.
- Pause deployments when latency p95 increases by >35% for more than 30 minutes.

## Instrumentation checklist
- [ ] Log `query_id`, `retrieved_chunk_ids`, `response_chunk_ids`, and `model_version` per request.
- [ ] Store embeddings in a feature store that supports version tags and TTLs.
- [ ] Export metrics to the shared observability stack with dashboards per workspace/tenant.
- [ ] Capture red-team prompts and failed cases for archive + retraining.

## Remediation workflow
1. Identify whether degradation stems from retriever drift, prompt regressions, or knowledge freshness.
2. If freshness related, trigger the ingestion job and annotate `ResourceIndex.md` with the new corpus version/date.
3. For prompt issues, follow `Guides/prompt-library-curation-sop.md` to stage fixes.
4. Validate fixes with the regression suite, document results in `_META/UPDATE_LOG.md`, and tag the deployment commit.

Keep this playbook close to `Guides/rag-telemetry-operations.md`; telemetry shows the raw signals while this playbook dictates how to interpret and act on them.
