# AI Notes – Assistant Workflows

## Copilot Collaboration Patterns
- **Plan → Verify → Generate.** Use AI to draft plans, but confirm acceptance criteria with humans before generating code or configs.
- **Chunk executions.** Keep prompts under 2k tokens by streaming repo facts from embeddings/context packs, not entire files.
- **Feedback loops.** Record user feedback (👍/👎, inline comments) and feed it back into evaluation harnesses weekly.

## When to Use AI
| Scenario | Recommended Approach |
| --- | --- |
| Boilerplate or refactors | Let AI draft changes, then run automated diff checks + targeted unit tests. |
| Incident response | Use assistants for timeline assembly and runbook lookup, not for direct remediation until after human approval. |
| Documentation | Pair-write with AI, then push through the Docs Review Checklist to confirm terminology and tone. |
| Code reviews | Apply AI suggestions as review comments; do not allow bots to “approve” PRs automatically. |

## Prompt Hygiene
1. Describe the business impact, constraints, and compliance posture explicitly.
2. Provide structured input (tables, JSON, pseudo-code) to make downstream assertions easier.
3. Use rejection sampling: ask the model to critique its own answer before taking action.
4. Capture deterministic acceptance tests in the prompt so the model reasons about pass/fail criteria.

## Evaluation & Telemetry
- Log per-request metadata: user, feature flag, prompt hash, guardrail verdict, elapsed time.
- Maintain slice metrics for sensitive categories (PII queries, deployment actions, financial data).
- Wire evaluations into CI so assistant prompts regress like normal code (golden sets, hallucination tests, jailbreak suites).
