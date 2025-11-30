# Environment Setup Program

This domain defines how cloud and on-premises environments are provisioned, hardened, and kept in sync across teams. It packages automation runbooks, guardrails, and AI guidance so every workspace—from dev sandboxes to regulated prod tenants—can be recreated deterministically.

## Charter
- Provide codified workflows for provisioning, bootstrapping, validating, and decommissioning environments.
- Enforce identity, secrets, network, and compliance baselines through automation and policy-as-code.
- Deliver observability and drift detection so environment health is continuously measured.

## Required Artifacts
| Artifact | Purpose |
| --- | --- |
| README | Explains scope, charter, and maturity targets. |
| GOLDEN_RULES | Non-negotiable guardrails for any environment change. |
| AI_NOTES | Ground copilots that assist with provisioning or audits. |
| ArchiveIndex | Tracks retired environment blueprints and successors. |
| ResourceIndex | Inventory of all manifest-registered environment assets. |

## Maturity Targets
1. Every environment type (dev/test/stage/prod) has codified IaC modules and automated bootstrap scripts.
2. Zero-touch provisioning is available via pipeline or chatops with policy enforcement and approvals.
3. AI copilots can draft setup plans but must cite control checks and request human sign-off.
4. Drift between declared state and actual infra is detected within one hour for critical systems.

## How to Use
1. Start with the `environment-bootstrap-runbook.md` to stand up a fresh stack.
2. Apply the `environment-hardening-checklist.md` before granting team access.
3. Monitor the `environment-telemetry-dashboard.md` to verify health, drift, and cost budgets.
4. Keep AI copilots aligned with the AI notes before asking for provisioning or remediation help.
