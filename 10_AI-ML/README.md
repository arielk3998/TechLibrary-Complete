# AI & ML Domain

The AI & ML domain aggregates references, playbooks, and checklists for working with applied machine learning systems, foundation models, and vector databases. Use it as the canonical place for:

- Prompt engineering and AI assistance guidelines.
- Computer vision and classic ML techniques.
- Retrieval-augmented generation (RAG) and vector search operations.
- MLOps workflows covering data quality, evaluation, deployment, and safety.

## Folder map
- `AI_Assistance/` — Prompt patterns, guardrails, and evaluation tools for copilots.
- `ImageProcessing/` — OpenCV tutorials, perceptual hashing research, and related docs.
- `MachineLearning/` — Model training/evaluation guides and algorithm primers.
- `LLMIntegration/` — API integration patterns for GPT/Ollama plus safety baselines.
- `VectorSearch/` — Index tuning, ANN libraries, and retrieval benchmarking.
- `RAG/` — Architectural templates for retrieval pipelines and grounding data.
- `Performance/` — Latency/throughput data for ML-heavy services.
- `Guides/` — Governance kits (prompt library SOPs, evaluation matrices, rollout control planes).
- `Agents/` — Promotion templates, readiness checklists, and tool graph design notes for autonomous workflows.

## Governance package
- **Prompt + agent ops:** `Guides/prompt-library-curation-sop.md` and `Guides/agent-safeguards-playbook.md` define intake rules, tool graphs, and approval triggers.
- **Evaluation & telemetry:** `Guides/llm-evaluation-slice-matrix.md`, `Guides/rag-telemetry-operations.md`, `Guides/rag-quality-signal-playbook.md`, and `Guides/context-window-budgeting-guide.md` keep workflows testable and cost-aware.
- **Reliability & safety:** `Guides/vector-index-hardening-checklist.md`, `Guides/model-release-control-plane.md`, `Guides/ai-safety-incident-playbook.md`, and `Guides/model-risk-register-template.md` document release gates, incident handling, and risk posture.
- **Agent promotion:** `Agents/agent-handoff-readiness-checklist.md` ensures sandbox-built agents clear safety, observability, and comms gates before production.

## Operating cadence
- Run `TechLibrary: Validate All` after any net-new resource import, recording the timestamp in `_META/UPDATE_LOG.md`.
- Refresh `Guides/model-risk-register-template.md` entries every quarter (≤90 days) and whenever a model/prompt contract changes.
- Keep RAG telemetry dashboards aligned with `Guides/rag-quality-signal-playbook.md` metrics and page on any sustained regression.
- During releases, execute the slice matrix + RAG regression suites first; only then update `_META/RESOURCE_MANIFEST.json` and `ResourceIndex.md` with the new artifact metadata.

## Outstanding backlog watchlist
- Finish population of `Agents/` with tooling specs (tool schemata, evaluation corpora) for multi-step agents.
- Add more vendor-differentiated samples (Azure, OpenAI, Anthropic, local) to `LLMIntegration/`.
- Backfill image model safety tests in `ImageProcessing/` (current docs skew toward feature extraction only).

## Contribution expectations
1. Every new resource must include provenance (URL, version/date, publisher) inside the markdown front matter or header block.
2. Summaries should explain *why* the artifact matters (deployment guardrail, optimization recipe, etc.).
3. Prefer vendor-neutral explanations; if a resource references a vendor feature, document equivalent terminology for the other major clouds.
4. Flag any usage restrictions or licenses near the top of the file to simplify compliance reviews.
5. Cross-link new artifacts into the manifest (`_META/RESOURCE_MANIFEST.json`) and update `ResourceIndex.md` plus `_META/UPDATE_LOG.md` immediately after publishing.
