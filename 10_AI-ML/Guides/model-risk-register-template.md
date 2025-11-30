# Model Risk Register Template

Track every model (LLM, embedding encoder, classical ML artifact) plus associated deployment context so auditors can trace ownership, reviews, and mitigations.

## How to use this template
1. Create one row per deployed model (fine-tuned checkpoints, vendor endpoints, or third-party services).
2. Update the register every time a model changes weights, prompt contracts, or data sources.
3. Store the register alongside release notes and link it inside incident reports or change requests.
4. Re-run the `Guides/llm-evaluation-slice-matrix.md` battery whenever a row's `Change Type` is not "Documentation".

## Register columns
| Field | Description | Owner |
| --- | --- | --- |
| Model Name | Human-readable name + semantic version (e.g., `claims-screener v2.3`). | Model steward |
| Provider / Location | Vendor/service plus region or cluster. | Platform owner |
| Primary Use Case | Workflow or product surface powered by the model. | Product owner |
| Data Lineage | Training/evaluation datasets with consent/licensing callouts. | Responsible AI |
| Change Type | `New`, `Fine-tune`, `Prompt`, `Config`, or `Documentation`. | Release manager |
| Risk Rating | `Critical`, `High`, `Medium`, or `Low` based on blast radius and sensitivity. | Risk committee |
| Evaluations | Last evaluation suite (accuracy, bias, safety) + date. | QA lead |
| Guardrails | Linked guardrail configs, filters, or policies. | Safety engineer |
| Telemetry Hook | Dashboard/alert references proving the model is observable. | Observability lead |
| Next Review | Date of the next formal review (≤90 days). | Model steward |

## Sample entry
| Model Name | Provider / Location | Primary Use Case | Data Lineage | Change Type | Risk Rating | Evaluations | Guardrails | Telemetry Hook | Next Review |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `claims-screener v2.3` | Azure OpenAI (East US) | Claims triage assistant | Synthetic adjudication set v4 + red-team augmentations | Fine-tune | High | Safety + bias slices completed 2025-11-15 | `agent-safeguards-playbook.md` policy pack A | `rag-telemetry-operations.md` dashboard `aoai-claims` | 2026-02-15 |

## Governance checklist
- [ ] Each model row has a named technical and business owner.
- [ ] Risk ratings align with the broader enterprise risk matrix (map `Critical/High/Medium/Low`).
- [ ] Guardrail references resolve to version-controlled assets (policy JSON, SOPs, or prompt files).
- [ ] Telemetry hooks include alert thresholds and escalation channels.
- [ ] Rows older than 90 days trigger a review reminder via automation or calendar holds.

Store completed registers beside the release artifact (e.g., `/releases/<model>/risk-register.md`) and reference them from `_META/RESOURCE_MANIFEST.json` so auditors can trace freshness.
