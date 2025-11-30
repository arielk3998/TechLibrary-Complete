# AI Notes – Pattern Guidance

## Where AI Helps
- **Discovery:** Summarize catalogue metadata to shortlist patterns that match constraints (regulatory tier, latency, data gravity).
- **Gap analysis:** Compare a solution draft to approved patterns and highlight deltas or anti-patterns.
- **Evidence packaging:** Draft review packets, ADRs, and test matrices referencing required controls.
- **Telemetry triage:** Cluster adoption metrics and surface hotspots where a pattern needs enablement or retirement.

## Guardrails
| Scenario | Requirement |
| --- | --- |
| AI recommends a pattern | Include policy tags, version, and validation checklist plus at least two trade-offs. |
| AI flags deviations | Provide links to instrumentation proving the drift; never rely on speculation. |
| AI drafts ADRs | Cite authoritative sources (catalogue entries, security standards) and mark assumptions for human confirmation. |
| AI proposes new patterns | Route through the formal review workflow and require human owner assignment. |

## Prompting Tips
1. Always pass the business/technical constraints, non-functional requirements, and data classifications.
2. Provide the latest Golden Rules plus the list of retired patterns to avoid resurrecting bad practices.
3. Ask the assistant to enumerate validation steps (tests, chaos, threat modeling) alongside design advice.
4. Require the assistant to output structured metadata (pattern ID, maturity, telemetry hooks) for catalog updates.

## Telemetry & Evaluation
- Track AI-authored ADRs vs. human-authored ones for accuracy and post-review defects.
- Monitor how often AI suggestions are overturned and why (missing constraints, hallucinated controls, etc.).
- Maintain a red-team corpus of malicious prompts (e.g., bypassing segregation rules) to regression-test AI guardrails.
