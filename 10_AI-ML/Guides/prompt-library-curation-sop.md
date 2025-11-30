# Prompt Library Curation SOP

This SOP keeps prompt assets auditable so copilots and agents share the same guardrails.

## Intake and triage
- Require a Git issue for every proposed prompt with objective, target model, and safety considerations.
- Reject prompts that depend on undisclosed private data or exceed 6K tokens before context packing.
- Tag prompts as `analysis`, `action`, or `routing` to set the allowed tool surface.

## Quality gates
| Gate | Owner | Required Evidence |
| --- | --- | --- |
| Safety | Responsible AI reviewer | Prompt red-team run with jailbreak corpus + results |
| Accuracy | Domain SME | Before/after transcript showing improved completion quality |
| Cost | Platform owner | Token projection ≤ configured workflow budget |

## Versioning workflow
- Store prompts as markdown under `AI_Assistance/PromptPatterns/` with semantic version headers (`prompt: vMAJOR.MINOR.PATCH`).
- Require changelog entries describing parameter tweaks, tool whitelist changes, and evaluation deltas.
- Promote prompts to "stable" only after 3 consecutive production runs without regression alerts.

## Distribution
- Publish approved prompts to the Prompt Registry JSON used by orchestrators; include SHA256 for integrity checks.
- Notify affected teams via release notes and update embeddings/index caches if retrieval relies on prompt text.
- Archive superseded prompts in `Archive/` with retired date and replacement link.
