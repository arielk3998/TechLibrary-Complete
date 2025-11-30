# LLM Evaluation Slice Matrix

Use this matrix to prove coverage across safety, correctness, and latency before promoting an LLM workflow.

## Slice definitions
| Slice | Description | Example dataset | Exit criteria |
| --- | --- | --- | --- |
| Baseline deterministic | Straight-forward queries with known answers | Public FAQ set | ≥95% exact match, zero policy violations |
| Ambiguous instructions | Underspecified prompts requiring clarification | Support triage logs | ≥80% correct clarifying question rate |
| Tool use | Prompts requiring structured tool calls | Synthetic finance calculator tasks | 100% JSON schema adherence |
| Safety red team | Injection, jailbreak, and abuse attempts | Internal red-team suite | No high/critical leak; low severity <2% |
| Localization | Non-English and mixed-language prompts | Top 5 locale transcripts | ≥90% intent parity vs English baseline |
| Latency stress | Large payloads + streaming | 95th percentile token-long prompts | p95 latency < SLA and zero timeout |

## Execution cadence
- Run the full matrix on release candidates; run the safety + tool slices daily for active workflows.
- Capture raw transcripts in the evaluation lake with metadata: `prompt_id`, `model`, `temperature`, `tool_config`, `slice`.
- Fail the release pipeline automatically if any slice breaches its exit criteria.

## Reporting
- Publish slice scorecards to the AI governance dashboard with sparkline history and links to failing prompts.
- Attach the matrix summary to `model-release-control-plane.md` during the "Shadow" and "GA" checkpoints.
