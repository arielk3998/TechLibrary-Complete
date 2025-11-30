# AI Usage Notes

These notes document how we apply automation and AI assistance within the AI & ML domain itself.

## Prompting guardrails
- Always include task context (system boundaries, data sensitivity) in the system prompt.
- Inject the current `GOLDEN_RULES` summary into long-running agent sessions.
- Clip tool outputs to <4k tokens before streaming back to copilots to prevent OOM issues.
- Route every new or modified prompt through `Guides/prompt-library-curation-sop.md` so intake, review, and archiving are traceable.

## Validation expectations
- LLM-generated code or configs must pass style linters and unit tests before commit.
- Summaries of research papers require manual citation review; copy numbers verbatim.
- When using model-written SQL/regex, stage it in read-only mode and capture explain plans first.
- Apply the slices in `Guides/llm-evaluation-slice-matrix.md` for every release candidate and store transcripts with slice metadata.
- For RAG pipelines, replay failed prompts through `Guides/rag-telemetry-operations.md` to confirm instrumentation before declaring a fix.
- Track golden metrics (citation accuracy, grounded-answer rate, latency, token cost) via `Guides/rag-quality-signal-playbook.md` and log remediation steps when thresholds breach.

## Data handling
- Do not paste customer-identifiable secrets into third-party models. Use synthetic/sanitized samples.
- All embeddings/prompt logs go through the shared observability pipeline with encryption at rest.
- Budget context tokens with `Guides/context-window-budgeting-guide.md` and file a work item if p95 usage exceeds 80% of the configured ceiling.

## Incident response
- If an AI workflow emits policy-violating content, capture the prompt/response pair, file an incident in the Security queue, and rotate API keys associated with that workflow.
- Use `Guides/ai-safety-incident-playbook.md` for timelines, communication cadence, and remediation steps.
- After containment, review `Guides/model-release-control-plane.md` to see which checkpoint failed and adjust the release template accordingly.
- Whenever a model or agent changes status, update the register defined in `Guides/model-risk-register-template.md` and confirm an owner is on-call for the next 90 days.
- Before handing agents to production teams, run `Agents/agent-handoff-readiness-checklist.md` and attach the signed checklist to the incident/launch record.
