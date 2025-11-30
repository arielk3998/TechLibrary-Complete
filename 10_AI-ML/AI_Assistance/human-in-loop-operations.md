# Human-in-the-Loop Operations Guide

Codify when and how people intervene in assistant workflows.

## Roles
- **Assistant Owner:** accountable for roadmap, telemetry, risk posture.
- **Safety Reviewer:** approves prompt/policy changes and jailbreak mitigations.
- **On-call Engineer:** triages incidents, manages kill switches, coordinates rollbacks.

## Escalation Triggers
| Trigger | Action |
| --- | --- |
| Guardrail or moderation failure | Auto-disable action, alert Safety Reviewer. |
| Accuracy < 95% on golden set | Freeze new rollouts, retrain prompts, add eval cases. |
| Sensitive data detected in output | Page security, capture transcript, start incident response. |

## Runbook Integration
- Store escalation steps in the main incident management tool with quick links to assistant dashboards.
- Provide `/override` commands so humans can take direct control of workflows.
- Document manual approval checklists aligned with SOC2/ISO controls.

## Continual Improvement
- Rotate humans through shadowing sessions to observe assistant suggestions in real time.
- Pair metrics (manual edits vs AI suggestions) to identify areas for prompt tuning.
- Capture improvement tasks in backlog with owners and due dates.
