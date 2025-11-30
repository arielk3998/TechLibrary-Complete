# Error Database Program

This domain standardizes the capture, classification, and remediation of production errors so teams can prevent recurrences and share learnings. It complements incident management by turning error telemetry into a governed catalog with owners, metadata, and automated regression guards.

## Charter
- Maintain a single taxonomy and severity model for application, platform, and data errors.
- Ensure every high-impact error has linked detection signals, runbooks, and mitigation status.
- Provide AI-ready datasets so copilots can surface related issues, suspected root causes, and fixes.

## Required Artifacts
| Artifact | Purpose |
| --- | --- |
| README | Orientation to scope, charter, and usage patterns. |
| GOLDEN_RULES | Non-negotiable guardrails for logging and sharing error data. |
| AI_NOTES | Guidance for copilots that query or summarize the catalog. |
| ArchiveIndex | Tracks retired error classes and merged signatures. |
| ResourceIndex | Manifest-backed inventory of Error DB assets. |

## Maturity Targets
1. 100% of Sev1/Sev2 incidents create or update an error entry with owner, runbook, and detection signal.
2. Automated correlations surface repeat offenders and linked regressions within 24 hours.
3. AI copilots can propose mitigations but must cite catalog evidence and verification steps.
4. Executive dashboards show top error themes, MTTR trends, and automation coverage.

## How to Use
1. Follow the `error-intake-and-triage.md` guide when adding or merging error signatures.
2. Use the `error-remediation-playbook.md` to drive cross-team fix plans with telemetry checkpoints.
3. Monitor the `error-telemetry-dashboard.md` blueprint to ensure alerts, trends, and KPIs stay healthy.
4. Keep AI copilots grounded with the AI notes before asking for mitigation ideas or related history.
