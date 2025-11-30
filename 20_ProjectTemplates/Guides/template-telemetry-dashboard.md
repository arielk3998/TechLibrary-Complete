# Template Telemetry Dashboard Blueprint

Monitor how templates perform in the wild.

## Metrics
- **Adoption:** Number of clones/forks, init scripts executed, environments bootstrapped.
- **Health:** Percentage of projects still aligned with latest version, drift rate, policy violation count.
- **Lifecycle:** Time from template release to first production deployment, upgrade lag.
- **Quality:** Regression rate, incident count traced to template bugs, CI pass rate post-clone.

## Data Feeds
| Source | Signal |
| --- | --- |
| Catalog registry | Template metadata, owner, verification date. |
| CI/CD telemetry | Pipeline outcomes immediately after template adoption. |
| Drift scanners | Compliance status per project. |
| Support tickets | Template-related issues, severity trends. |

## Visualization
- Provide drilldowns per template with sparkline trends.
- Highlight top blocker categories and recommended remediations.
- Include SLA widgets (e.g., templates must be reverified every 90 days).

## Alerts
- Trigger when adoption spikes without verification (possible marketing launch).
- Alert on high drift or regression rates to prioritize backlog work.
- Notify owners when verification window is about to expire.
