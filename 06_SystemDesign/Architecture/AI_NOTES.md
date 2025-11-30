# AI Usage Notes – Architecture & Patterns

## Prompting
- Provide domain context (industry, scale, regulatory drivers) and non-functional requirements so AI suggestions stay relevant.
- Include current state diagrams or textual topology summaries; without them, models guess about service count and data flows.
- Ask for trade-off matrices instead of "best architecture"; require pros/cons against latency, cost, operability.

## Validation
- Trace AI-proposed designs back to `GOLDEN_RULES.md`; reject outputs lacking bounded contexts, explicit SLOs, or failure paths.
- Run threat modeling or performance modeling on generated diagrams before implementation.
- Require ADR drafts referencing the AI conversation; reviewers must sign off before merging documentation/code.

## Data handling
- Redact customer names, PII, and production endpoints from diagrams shared with external models.
- Replace traffic numbers with ranges or normalized units when confidentiality is a concern.

## Incident response
- If AI guidance causes architectural regressions (e.g., cascading failures due to unbounded fan-out), capture prompts/responses, revert decisions via ADR, and file a postmortem entry under SystemDesign.
