# AI Notes – Error Intelligence

## Recommended Uses
- Summarize incident timelines and map them to existing catalog entries.
- Suggest similar errors based on stack traces, service ownership, or telemetry anomalies.
- Draft remediation tasks, regression tests, and communications referencing catalog metadata.
- Highlight missing fields (owner, detection signal, SLA) in new entries.

## Guardrails
| Scenario | Requirement |
| --- | --- |
| Handling PII | Automatically redact before sharing summaries; decline if redaction fails. |
| Severity downgrade | Require human approval with justification tied to impact metrics. |
| Fix suggestions | Provide supporting evidence (logs, diffs, prior fixes) plus validation plan. |
| Cross-system correlations | Cite telemetry sources and confidence score; never auto-merge records. |

## Prompting Tips
1. Provide error ID, service/component, severity, and latest telemetry snapshot.
2. Include relevant runbook links, mitigation status, and dependencies.
3. Ask AI to output structured fields (e.g., `owner`, `signals`, `next_actions`) for easy ingestion.
4. Require callouts for missing data or conflicting signals so humans can triage quickly.

## Telemetry & Evaluation
- Track accuracy of AI-suggested correlations and time saved triaging duplicates.
- Monitor privacy redaction success rate; trigger alerts if PII leaks occur.
- Measure reduction in MTTR for entries touched by AI vs. control group.
