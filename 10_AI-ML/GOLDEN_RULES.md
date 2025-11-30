# AI & ML Golden Rules

1. **Document provenance and consent.** Link to upstream licenses, note training-data ownership, and record when datasets are synthetic, anonymized, or production-derived.
2. **Ground AI outputs with verifiable context.** Retrieval and prompt templates must cite the source documents used to generate answers.
3. **Separate evaluation from training.** Keep holdout datasets immutable and versioned; never tune hyperparameters on evaluation-only corpora.
4. **Design for human-in-the-loop approvals.** Risky actions (code changes, infrastructure commands, external emails) require explicit reviewer sign-off.
5. **Log prompts, responses, and decisions.** Redact secrets but keep enough metadata for audit/regression; retention minimum of 30 days.
6. **Rate-limit and budget usage.** Enforce max tokens/cost per workflow to prevent runaway spend or abuse.
7. **Defend against prompt injection and jailbreaks.** Apply content filters before/after LLM calls; sandbox tool execution.
8. **Bias/safety testing is non-optional.** Track fairness metrics per release and escalate regressions just like security issues.
9. **Prove coverage before shipping.** Run the slices in `Guides/llm-evaluation-slice-matrix.md` for each release candidate and block promotion on any failure.
10. **Instrument RAG + incident workflows.** Keep telemetry from `Guides/rag-telemetry-operations.md` and follow `Guides/ai-safety-incident-playbook.md` whenever policy violations surface.
11. **Catalog every model + agent.** Register owners, evaluations, and next-review dates using `Guides/model-risk-register-template.md`, and refuse production access until `Agents/agent-handoff-readiness-checklist.md` is signed.
