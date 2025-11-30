# AI-Assisted Documentation SOP

Control how AI copilots participate in authoring and reviewing docs.

## Intake
- Register each AI workflow (prompt pack, toolchain, model) with owner + purpose.
- Define allowed content types (summaries, outlines, examples) vs. prohibited ones (net-new API descriptions).

## Prompt hygiene
- Always include: audience, tone, acceptance criteria, canonical sources, banned terms.
- Mask secrets and replace with placeholders.
- Require the model to cite source filenames/sections or respond "insufficient context".

## Review gates
| Gate | Owner | Evidence |
| --- | --- | --- |
| Accuracy | SME | Diff vs. source docs, inline comments resolved. |
| Style | Technical Writer | Vale/terminology report + manual edits. |
| Compliance | Security/Legal | Data classification + sharing approval log. |

## Logging
- Capture prompt, response, model version, and reviewer IDs in the PR description.
- Store logs for ≥90 days for audit and retraining.

## Incident handling
- If AI output introduces errors/leaks, pause the workflow, notify ownership list, and add the scenario to the guardrail test suite.
- Update this SOP, add regression prompts, and train reviewers on the new failure mode.

Do not treat AI output as final—this SOP ensures humans remain accountable for every published word.
