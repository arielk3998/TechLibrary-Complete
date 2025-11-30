# AI Notes – Workflow Automation

## Copilot Participation
- **Intake triage:** Summarize tickets, tag components, and suggest priority; humans confirm before committing.
- **Release comms:** Draft release notes and stakeholder updates; reviewers verify accuracy and compliance.
- **Postmortems:** Generate initial timelines and impact analysis from telemetry, then incident owner validates.

## Guardrails
| Scenario | Requirement |
| --- | --- |
| AI proposes approvals | Must include rationale referencing risk matrix; approver signs off manually. |
| AI updates workflow artifacts | Diff must be reviewed via PR with tests (lint, schema) before merge. |
| Sensitive data in prompts | Use redaction middleware and attach ticket IDs to transcripts for auditing. |

## Prompt Guidelines
1. Provide workflow metadata: change type, risk score, environments, deadlines.
2. Ask copilots to cite source URLs or ticket IDs for every recommendation.
3. Include acceptance criteria (e.g., “Response must include CAB date, rollout guardrails, rollback owner”).
4. Capture confidence ratings and require AI to propose escalation paths when confidence < 0.8.

## Evaluation
- Maintain golden corpora of past release notes, CAB packets, and postmortems.
- Track metrics: triage accuracy, note quality, time saved vs manual baselines.
- Run jailbreaking tests focused on unauthorized approvals or scope creep.
