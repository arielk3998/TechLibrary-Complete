# AI Notes – Environment Automation

## Safe Use Cases
- Draft Terraform/Bicep/CloudFormation modules based on approved blueprints.
- Generate comparison reports between desired state and detected drift.
- Suggest remediation steps for failed guardrails or compliance checks.
- Produce operator runbooks and communications after environment changes.

## Guardrails
| Scenario | Requirement |
| --- | --- |
| Provisioning commands | Run in plan/dry-run mode; include change summary and policy evaluation results. |
| Network or IAM changes | Cite request ticket, blast radius analysis, and rollback script. |
| Secret handling | Refuse to output raw secrets; use references to secret stores only. |
| Cost optimizations | Provide cost deltas plus performance/availability impact assessment. |

## Prompting Tips
1. Provide environment tier, region, cloud account, and compliance tags.
2. Include Golden Rules plus relevant runbook links and policy-as-code repositories.
3. Ask for structured outputs (plan, validation, rollback, telemetry updates) so scripts can consume them.
4. Require the assistant to flag missing context (e.g., network CIDRs, identity providers) before acting.

## Evaluation
- Track percentage of AI-generated plans approved without major edits.
- Monitor incidents caused by AI-assisted environment changes (target zero).
- Run adversarial prompts (e.g., bypassing MFA) to ensure guardrails reject unsafe requests.
