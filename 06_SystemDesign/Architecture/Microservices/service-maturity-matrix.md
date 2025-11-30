# Service Maturity Matrix

| Level | Characteristics | Required Artifacts |
| --- | --- | --- |
| L0 – Prototype | Single-node deploy, manual testing, no SLOs | README, runbook stub |
| L1 – Beta | Basic CI, metrics, on-call rotation | SLO doc, dashboard link, alert policy |
| L2 – Production | Multi-AZ deploy, automated canaries, error budgets enforced | Runbook, capacity plan, chaos test report |
| L3 – Platform Critical | Global failover, automated config rollbacks, compliance audits | Disaster recovery plan, dependency graph, quarterly tabletop results |

## Usage
- Assess each service quarterly; gaps become engineering roadmap items.
- Tie funding/support levels to maturity (e.g., L2 required before external launch).

## Metrics
- Mean time to detect (MTTD), mean time to recovery (MTTR), deployment frequency, dependency count.

## References
- Google SRE Workbook, Accelerate metrics, ThoughtWorks Technology Radar.
