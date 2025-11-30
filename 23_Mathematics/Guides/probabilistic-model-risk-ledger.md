# Probabilistic Model Risk Ledger

Maintain this ledger for Bayesian networks, stochastic simulations, forecasting models, and any workflow that outputs probabilities.

## Required columns
| Field | Description |
| --- | --- |
| Model ID / Version | Semantic version tied to code/notebook commit. |
| Owners | Technical + business owners with contact info. |
| Primary Use Case | e.g., demand forecasting, anomaly detection, scientific inference. |
| Data Lineage | Training/evaluation datasets, sampling windows, collection notes. |
| Assumptions | Distributional assumptions, independence claims, priors. |
| Validation Status | Link to latest `Guides/statistical-validation-slice-matrix.md` artifact and date. |
| Numerical Diagnostics | Link to `Guides/numerical-stability-diagnostics-playbook.md` evidence. |
| Risk Rating | Critical / High / Medium / Low with rationale. |
| Telemetry & Alerts | Dashboards, thresholds, on-call rotations. |
| Next Review Date | ≤ 90 days for high-risk models. |

## Process
1. Create a row for every model before it reaches production.
2. Update the row whenever assumptions, data, or code change materially.
3. Attach mitigation plans when risk rating is Critical/High; assign owners to close them.
4. Export the ledger (CSV/JSON) for auditors and link it inside `_META/RESOURCE_MANIFEST.json` entries.

Leverage this ledger alongside AI/ML model registers to ensure mathematics-heavy components remain traceable.
