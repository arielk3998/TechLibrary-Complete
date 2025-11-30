# AI Notes – Template Automation

## Where to Use AI
- **Scaffold generation:** Draft boilerplate code, README skeletons, and CI workflows. Humans verify security posture.
- **Drift detection:** Compare live repos to template baselines and summarize gaps.
- **Upgrade planning:** Generate dependency bump PRs with changelog digests and test plans.
- **Docs & demos:** Produce walkthroughs, sample data, and quickstart videos based on template metadata.

## Guardrails
| Scenario | Requirement |
| --- | --- |
| AI edits IaC or deployment files | Must pass policy-as-code checks (e.g., OPA, Checkov) and security review. |
| AI updates dependencies | Include SBOM diff + vulnerability scan results. |
| AI suggests template selection | Provide decision tree output with constraints and rationale. |

## Prompting Tips
1. Supply template taxonomy (language, framework, hosting target, compliance tags).
2. Include non-functional requirements (latency budgets, cost ceilings, data residency).
3. Ask AI to cite policies and runbooks referenced in its answer.
4. Require the assistant to identify tests and validation steps before recommending merges.

## Telemetry & Evaluation
- Track AI-authored commits per template and corresponding regression rates.
- Maintain golden corpora of provision/test logs to detect hallucinated steps.
- Run jailbreak tests focused on bypassing policy gates (e.g., disabling security scanners).
