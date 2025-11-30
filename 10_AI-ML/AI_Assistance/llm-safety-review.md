# LLM Safety Review Template

**Source of truth:** https://docs.anthropic.com/en/docs/build-with-claude/model-characteristics-and-guidelines

## Purpose
Use this template before launching any new AI assistant workflow. It captures safety boundaries, abuse considerations, and sign-offs.

## Sections
1. **Use case summary** — What problem the assistant solves, target audience, impact.
2. **Data inputs** — Types of data provided (public, confidential, regulated) and masking approach.
3. **Capability scope** — Allowed vs disallowed actions, escalation triggers.
4. **Risk assessment** — Prompt injection, data exfiltration, bias, misinformation, IP leakage.
5. **Mitigations** — Moderation filters, guardrail prompts, rate limits, human review.
6. **Testing evidence** — Red-teaming results, bias metrics, regression history.
7. **Approvals** — Product, Security, Legal, Privacy stamps with dates.

## Usage tips
- Keep the template living; update after each major release.
- Link to supporting artifacts (evaluation reports, Jira tickets, dashboards).
- If risk categories fall outside policy thresholds, escalate before deployment.
