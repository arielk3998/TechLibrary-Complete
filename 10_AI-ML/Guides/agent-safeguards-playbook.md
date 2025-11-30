# Agent Safeguards Playbook

Applies to autonomous or semi-autonomous agents orchestrating multiple tools.

## Design guardrails
- Define an explicit capability graph (tools → allowed inputs/outputs) and refuse unknown edges.
- Require `dry-run` mode that prints intended actions before execution when operating on prod systems.
- Limit recursive planning depth; enforce token + tool budget ceilings per task.

## Safety filters
- Wrap inbound/outbound messages with content classification (toxicity, PII leakage, jailbreak detection).
- Use signed tool responses so agents cannot spoof successful execution.
- Quarantine tool errors and send for human review instead of retrying indefinitely.

## Human-in-the-loop triggers
| Trigger | Action |
| --- | --- |
| Financial transaction | Require dual approval via workflow tool |
| Source control write | Open PR with template from `model-release-control-plane.md` |
| External communication | Route through templated drafts for manual send |

## Telemetry & auditing
- Log every planning step plus selected tool arguments; redact secrets before storage.
- Emit metrics: tool success rate, rollback count, human escalation count, per-agent cost.
- Review transcripts weekly; feed findings into `prompt-library-curation-sop.md` for updates.
