# Context Orchestration Playbook

Design assistants that assemble the minimum viable context for each request.

## Inputs
- **Profiles:** User role, repository, environment, entitlements.
- **Documents:** ADRs, runbooks, API specs aligned via embeddings.
- **Telemetry:** Recent incidents, deploys, feature flags.

## Workflow
1. **Detect intent** – Classify request type (bug triage, refactor, doc edits) using lightweight classifiers.
2. **Assemble packs** – Fetch context packs capped at 5k tokens: code snippets, schemas, policy excerpts.
3. **Rank & dedupe** – Score candidates by semantic similarity + freshness; discard stale/conflicting data.
4. **Annotate provenance** – Tag every snippet with source path, commit SHA, or URL.
5. **Feedback** – Capture whether the assistant actually used each context item (attention heuristics, citation parsing).

## Guardrails
- Redact secrets and customer data before embedding or injecting into prompts.
- Expire caches quickly for regulated data; rebuild packs per request when tokens include PCI/PII.
- Log context assembly decisions for auditing (why a file was included/excluded).

## Tooling
- Use vector DBs that support metadata filters (branch, owner, sensitivity label).
- Provide offline pack builders for air-gapped environments.
- Incorporate retrieval metrics (hit rate, coverage, hallucination correlation) into weekly health reviews.
