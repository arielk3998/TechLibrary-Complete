# Assistant Telemetry Dashboard Blueprint

Define the metrics every assistant team should visualize.

## Core Metrics
- **Usage:** daily active users, session counts, completion rates.
- **Quality:** success/deflection rate, human override frequency, CSAT.
- **Safety:** refusal rate, policy violation rate, jailbreak attempts blocked.
- **Latency:** p50/p95 response time, downstream action duration.

## Data Sources
| Source | Purpose |
| --- | --- |
| Prompt/response logs | Accuracy, refusal, safety metrics. |
| CI pipelines | Validation pass/fail, regression counts. |
| Incident tracker | Escalation trends, MTTR. |
| Product analytics | Feature flag exposure, adoption per persona. |

## Implementation Tips
- Use consistent metric names so runbooks and alerts map cleanly (e.g., `assistant.<name>.accuracy`).
- Build canned slices for sensitive scenarios (PII, payments, production writes).
- Automate weekly snapshots to compare human vs AI contribution trends.

## Alerting
- Set SLOs for refusal rate, latency, and escalation volume; integrate with PagerDuty/Teams.
- Correlate telemetry with code or prompt deployments for rapid rollback decisions.
