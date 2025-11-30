# Intake & Triage Playbook

Ensure new work requests enter the system with clarity and speed.

## Intake Checklist
- [ ] Problem statement + user impact defined.
- [ ] Success metrics and target release window captured.
- [ ] Dependencies (teams, services, data) listed.
- [ ] Risk pre-score + compliance tags set.
- [ ] AI triage summary reviewed by human owner.

## Routing Rules
| Request Type | Route To | SLA |
| --- | --- | --- |
| Sev 1 incident | Incident commander / SRE | Immediate |
| Customer escalation | Account team + product owner | 2h |
| Feature request | Product triage board | 24h |
| Technical debt | Engineering triage rotation | 48h |

## Tooling
- Use forms with mandatory fields to prevent incomplete submissions.
- Automate tagging using NLP models but require human confirmation.
- Provide dashboards for intake volume, SLA adherence, and bounce rate.

## Quality Gates
- Reject requests missing acceptance criteria; send template response.
- Flag duplicate requests using similarity search and link them.
- Escalate after SLA breach with automated reminders + assignment rotation.
