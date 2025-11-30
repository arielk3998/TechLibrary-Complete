# LLM Guardrail Safety Checklist

**Source of truth:** https://learn.microsoft.com/en-us/azure/ai-services/openai/concepts/safety

## Preflight
- Map the workload to Microsoft Responsible AI categories (information, code, actions).
- Select moderation categories and thresholds aligned to business risk.
- Define fallback UX when prompts or responses are blocked.

## Runtime controls
- Add pre-LLM filters: prompt length limits, allowlist of URLs, secret scanning.
- Post-process responses with moderation + regex/rule-based checks.
- Rate-limit by tenant/user plus total token budget.
- Inject safety/system messages every turn; never rely solely on user content.

## Monitoring
- Stream prompts/responses to a secure log sink.
- Alert when the block rate spikes or when prompts hit disallowed categories.
- Perform red-team attack suites before production launches.

## Incident response
- Freeze automation triggers, rotate API keys, and notify security when safety filters fail.
- Capture repro steps and add them to the regression suite.
