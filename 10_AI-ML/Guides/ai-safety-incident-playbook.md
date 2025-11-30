# AI Safety Incident Playbook

Use this playbook whenever an AI workflow emits policy-violating or harmful content.

## Detection channels
- Automated toxicity/PII classifiers on outbound responses.
- Manual bug reports from users or reviewers.
- Telemetry alerts from `agent-safeguards-playbook.md` (e.g., repeated escalations).

## Response timeline
1. **T+0 minutes:** Freeze affected workflows via feature flag; capture offending prompt/response pair.
2. **T+15 minutes:** Convene Responsible AI squad, classify severity (Critical, High, Medium, Low).
3. **T+30 minutes:** File incident record, rotate impacted API keys, and notify security if data exposure suspected.
4. **T+60 minutes:** Deploy mitigations (prompt adjustments, guardrail tuning, model downgrade) and validate with `llm-evaluation-slice-matrix.md` safety slice.

## Communication
- Inform stakeholders through the incident channel with timeline, blast radius, and user impact.
- Provide interim updates every 30 minutes until mitigated; share postmortem within 5 business days.

## Remediation checklist
- Update `GOLDEN_RULES.md` or AI notes if new rule is needed.
- Add failing prompts to the red-team corpus and rerun nightly.
- Verify manifest entries referencing affected workflows include refreshed checksums/timestamps.
