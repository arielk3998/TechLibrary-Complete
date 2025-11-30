# Pattern Adoption Telemetry Dashboard

## Core Metrics
| Metric | Description | Target |
| --- | --- | --- |
| Adoption Coverage | % of eligible teams using the pattern in production | > 75% within 2 quarters |
| Time-to-Adopt | Median weeks from approval to first production use | < 6 weeks |
| Regression Rate | Sev1/Sev2 incidents attributable to the pattern per quarter | 0 critical, < 2 high |
| Drift Alerts | Count of policy or implementation drift incidents | 0 open for >14 days |
| Enablement Debt | # of teams requesting help or waivers | Trend down quarter-over-quarter |

## Dashboard Views
1. **Funnel:** Intake → Pilot → Catalog → Adopted; identify bottlenecks.
2. **Heatmap:** Adoption vs. platform, region, or business unit to reveal enablement needs.
3. **Quality Overlay:** Layer regression rate on adoption to ensure scale does not increase risk.
4. **AI Insights:** Surface anomalies detected by AI (e.g., suspicious spikes in drift or waivers).

## Instrumentation Tips
- Attach pattern IDs to deployment pipelines and telemetry events for traceability.
- Feed ADR metadata into the dashboard so decision history is at hand.
- Store dashboard definitions as code (e.g., Terraform, Grafana JSON) with review gates.
