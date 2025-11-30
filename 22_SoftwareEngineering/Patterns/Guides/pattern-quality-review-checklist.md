# Pattern Quality Review Checklist

## Preparation
- Confirm the submission maps the problem, constraints, stakeholders, and alternatives.
- Validate that reference implementations exist in source control with automated tests.
- Ensure security, privacy, and compliance questionnaires are complete.

## Evaluation Dimensions
| Dimension | Questions |
| --- | --- |
| Architecture | Does the pattern define clear boundaries, scaling behavior, and failure isolation? |
| Reliability | Are SLOs, load/chaos evidence, and rollback strategies documented? |
| Security & Privacy | Are data flows classified, secrets isolated, and threat models reviewed? |
| Operability | Is telemetry defined (metrics, logs, traces) with dashboards and alerts? |
| Cost & Sustainability | Are capacity models, infra estimates, and carbon/cost targets tracked? |
| Adoption Enablement | Are starter kits, runbooks, and training links ready? |

## Decision Gates
1. Score each dimension 1–5; require a minimum average of 4 with no score below 3.
2. Capture dissenting opinions and mitigation actions in the ADR.
3. Block promotion until critical actions are closed or an explicit risk waiver is logged.
