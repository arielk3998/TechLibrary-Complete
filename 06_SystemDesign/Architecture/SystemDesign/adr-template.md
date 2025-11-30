# Architecture Decision Record (ADR) Template

```
ADR-<sequence>: <Decision Title>
Date: <YYYY-MM-DD>
Status: Proposed | Accepted | Deprecated | Superseded by ADR-XYZ
Context:
  - Business goals / drivers
  - Constraints (compliance, latency, cost)
  - Assumptions
Decision:
  - Summary of chosen approach
  - Diagram/links (PlantUML/Mermaid)
Options Considered:
  1. Option A – Pros/Cons
  2. Option B – Pros/Cons
Consequences:
  - Positive outcomes
  - Risks / follow-up work
Validation & Rollout Plan:
  - Metrics/SLO impact
  - Experiment/rollout steps
References:
  - Related ADRs, RFCs, tickets
```

## Guidance
- Keep ADRs lightweight (<2 pages) but link to detailed docs when necessary.
- Store under `06_SystemDesign/Architecture/SystemDesign/ADRs/` with sequential numbering.
- Require ADR link in PR descriptions for significant architectural code changes.
- Deprecate ADRs when decisions change; cross-link replacements.
