# Template Drift Monitoring Runbook

Detect and remediate divergence between live projects and their originating templates.

## Data Sources
- Repo scanners comparing file hashes against template baseline.
- IaC state diff tools (Terraform plan, ARM/Bicep what-if).
- Dependency graphs vs approved version ranges.
- Observability tags reporting template ID + version.

## Workflow
1. **Schedule Scans** – Nightly or weekly jobs per portfolio; log results centrally.
2. **Classify Drift** – Categories: benign customization, required upgrade, policy violation.
3. **Alert Owners** – Open issues/Tasks with diff summary, severity, suggested remediation.
4. **Assist with Fix** – Provide patch files or AI-generated PRs referencing template updates.
5. **Verify** – Rerun scans after remediation; update dashboard.

## Tooling
- Use templating CLI that can run in `--audit` mode to diff vs baseline.
- Maintain metadata file (e.g., `.template-origin.json`) in every project containing template ID/version.
- Integrate with chat/ITSM for incidents when critical guardrails drift (e.g., security scanners disabled).

## Metrics
- Drift rate per template, mean time to remediate, policy violation recurrence.
- Adoption of auto-remediation vs manual fixes.
- Correlation between drift and incident volume.
