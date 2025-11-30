# AI Assistant Release Runbook

Standard operating procedure for promoting assistants from experiment to production.

## Phases
1. **Design Review** – Capture use case, data boundaries, target KPIs, and safety mitigations.
2. **Alpha (internal)** – Dogfood with power users, collect pairing transcripts, label false positives/negatives.
3. **Beta (controlled)** – Enable for <10% of target personas with feature flags and tight monitoring.
4. **GA** – Publish release notes, update support playbooks, and register the assistant in inventory.

## Readiness Checklist
- ✅ LLM Safety Review approved.
- ✅ Evaluation suite covers jailbreak, hallucination, prompt injection, bias slices.
- ✅ Guardrail prompts versioned and stored in repo.
- ✅ Monitoring dashboards built (latency, adoption, refusal, escalation rates).
- ✅ Runbook + escalation contacts documented in on-call tooling.

## Launch Day Tasks
- Coordinate comms with Docs/Support; provide rollback plan and kill switch.
- Run smoke tests using scripted prompts to confirm critical flows.
- Capture baseline metrics for post-launch comparison.

## Post-Launch
- Hold a 7-day health review; file bugs for regressions or manual escalations.
- Schedule quarterly re-certification using updated evaluation corpora.
