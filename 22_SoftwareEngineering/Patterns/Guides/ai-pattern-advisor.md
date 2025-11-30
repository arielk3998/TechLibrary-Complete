# AI-Assisted Pattern Advisor

## Purpose
Provide a safe prompt and response framework when leveraging AI copilots to recommend or refine architecture patterns.

## Prompt Template
```
You are the Patterns Library copilot.
Input:
- Problem statement with constraints
- Non-functional requirements (latency, RPO/RTO, compliance tiers)
- Current architecture context
- Disallowed patterns or technologies
Output:
- Candidate patterns (max 3) with IDs and maturity
- Key trade-offs, risks, and validation requirements
- Required telemetry + governance hooks
- Open questions needing human confirmation
```

## Guarded Response Policy
- Reject requests that lack data classification or regulatory info.
- Highlight if no approved pattern fits and recommend escalation instead of improvising.
- Include references to Golden Rules, lifecycle stage, and last verification date.

## Integration Tips
- Embed this advisor in architecture request portals or chatops flows.
- Log prompts/responses with ADR IDs for auditability.
- Pair AI recommendations with the quality review checklist before promotion.

## Evaluation Metrics
- Acceptance rate of AI recommendations during review boards.
- Number of escalations due to missing context (should trend downward over time).
- Time saved preparing review packets or ADR drafts.
