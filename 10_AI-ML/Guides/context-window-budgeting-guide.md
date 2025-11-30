# Context Window Budgeting Guide

Prevent runaway cost/latency by budgeting tokens before every workflow ships.

## Inputs to track
- Prompt template size (system + user scaffolding).
- Tool output fan-out (per step max tokens).
- Retrieval payloads (per chunk tokens × chunk count).
- Safety appendices (guardrails, policy reminders).

## Budget formula
```
total_tokens = (base_prompt + tools + retrieval + safety) * expected_turns
```
- Keep `total_tokens` ≤ 60% of the model window to allow evaluation metadata + retries.
- Cap streaming workflows at 70% to avoid truncation mid-response.

## Optimization levers
- Compress instructions using numbered constraints rather than prose paragraphs.
- Summarize retrieval context with embeddings + semantic dedupe before injection.
- Apply response schemas so models return only the required fields.

## Monitoring
- Emit per-request token counts via OpenAI/Ollama telemetry; store histograms.
- Alert when p95 usage exceeds 80% of configured budget for more than 3 consecutive windows.
- Feed anomalies into `rag-telemetry-operations.md` to determine whether retrieval or prompting caused the spike.
