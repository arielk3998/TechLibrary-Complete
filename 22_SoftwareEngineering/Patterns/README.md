# Patterns Library

This domain curates reusable architecture and design patterns with the governance needed to apply them safely across products. It unifies solution blueprints, decision records, and enablement playbooks so that teams can adopt proven approaches without duplicating due diligence.

## Charter
- Maintain a single source of truth for approved patterns, their intents, and anti-patterns.
- Tie each pattern to implementation guides, telemetry hooks, and security/compliance obligations.
- Provide repeatable reviews, sunset workflows, and AI guardrails for pattern selection.

## Required Artifacts
| Artifact | Purpose |
| --- | --- |
| README | Explains scope, maturity targets, and consumption model. |
| GOLDEN_RULES | Non-negotiable guardrails for pattern authoring and adoption. |
| AI_NOTES | Gives copilots the context and constraints for advising on patterns. |
| ArchiveIndex | Tracks deprecated patterns plus migration references. |
| ResourceIndex | Inventory of registered patterns artifacts and IDs. |

## Maturity Targets
1. Every active pattern has an owner, telemetry, and published decision log.
2. Pattern reviews follow a standard scorecard before catalogue promotion.
3. AI copilots can recommend patterns but always cite controls and validation steps.
4. Drift and misuse are detected within one release cycle via observability hooks.

## How to Use
1. Start with the `pattern-lifecycle-operating-model.md` guide to understand roles, gates, and update cadence.
2. Use the review checklist and scorecard before approving new or updated patterns.
3. Instrument adoption telemetry so you can see where patterns need enablement or sunset.
4. Keep AI copilots grounded by including governance tags and non-functional constraints in prompts.
