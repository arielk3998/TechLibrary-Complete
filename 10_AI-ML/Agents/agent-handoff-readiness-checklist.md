# Agent Handoff Readiness Checklist

Use this checklist before promoting an AI agent from the experimentation sandbox into production workflows.

## 1. Design verification
- [ ] Agent charter defines primary/secondary goals, allowed tools, and decision boundaries.
- [ ] System + user prompts stored under version control with semantic versions.
- [ ] Human-in-the-loop steps mapped with escalation SLAs and backup owners.

## 2. Safety + compliance
- [ ] Agent passed `Guides/llm-evaluation-slice-matrix.md` with no Critical/High failures in the last 14 days.
- [ ] Guardrails from `Guides/agent-safeguards-playbook.md` applied (PII filters, jailbreak defenses, policy packs).
- [ ] Logs meet retention + redaction rules outlined in `AI_NOTES.md` (prompt/response capture, decision metadata).

## 3. Operational readiness
- [ ] Runbooks exist for top 5 failure modes (timeouts, tool errors, hallucinations, latency spikes, policy triggers).
- [ ] Observability funnels into the shared dashboards referenced by `Guides/rag-telemetry-operations.md`.
- [ ] Token/cost budgets aligned with `Guides/context-window-budgeting-guide.md` and tracked in automation.

## 4. Change management
- [ ] Model entry recorded in `Guides/model-risk-register-template.md` with owners and next review date.
- [ ] Deployment pipeline enforces approvals (risk, product, platform) and blocks on failing evaluation slices.
- [ ] Incident response plan linked to `Guides/ai-safety-incident-playbook.md` with clear paging paths.

## 5. Communication + training
- [ ] Release notes drafted for stakeholders describing capabilities, limits, and fallback behavior.
- [ ] Support teams trained on escalation process and know where to find transcripts/logs.
- [ ] FAQ or quick-start guide published in `README.md` or adjacent knowledge base.

Do not flip traffic to the agent until every checkbox is satisfied and the sign-off is documented in `_META/UPDATE_LOG.md`.
