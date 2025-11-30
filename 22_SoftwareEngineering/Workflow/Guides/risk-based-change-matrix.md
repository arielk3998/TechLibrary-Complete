# Risk-Based Change Matrix

Score changes objectively to determine testing, approvals, and rollout strategy.

## Inputs
| Dimension | Scale |
| --- | --- |
| Blast Radius | 1 (single user) – 5 (all customers) |
| Reversibility | 1 (instant rollback) – 5 (irreversible) |
| Novelty | 1 (config flag) – 5 (new architecture) |
| Compliance | 1 (no regulated data) – 5 (SOX/PCI impact) |

Total risk = sum of dimensions (max 20).

## Decision Table
| Risk Score | Required Actions |
| --- | --- |
| 0-6 (Low) | Peer review, automated tests, canary optional, no CAB. |
| 7-12 (Medium) | Peer review + QA sign-off, canary or shadow traffic, notify CAB. |
| 13-16 (High) | Formal CAB approval, dedicated release window, runbook dry run, on-call pairing. |
| 17-20 (Critical) | Executive approval, game day rehearsal, freeze window, real-time comms bridge. |

## Automation Hooks
- Store scores in ticket fields; pipelines read them to branch into appropriate stages.
- Block merges if risk score missing or inconsistent with change type metadata.
- Emit metrics (count by risk tier, change fail rate by tier) for dashboards.
