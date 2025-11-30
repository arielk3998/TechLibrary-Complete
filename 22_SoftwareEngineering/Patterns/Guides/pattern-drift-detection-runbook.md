# Pattern Drift Detection Runbook

## Objectives
- Detect deviations between approved pattern blueprints and live implementations.
- Prioritize remediation based on blast radius, compliance exposure, and customer impact.

## Detection Signals
- **Automated policy scans:** OPA/Conftest policies aligned to pattern guardrails.
- **Template diffing:** Compare IaC/modules in production vs. reference repo nightly.
- **Runtime telemetry:** Alert on latency/error envelopes associated with misuse.
- **ADR variance:** Flag teams that modify core decisions without board approval.

## Response Workflow
1. **Triage:** Classify drift severity (critical, major, minor) and open a tracked ticket.
2. **Contain:** Apply feature flags, throttles, or rollback procedures if risk is high.
3. **Remediate:** Pair with pattern steward to realign implementation or update blueprint.
4. **Verify:** Re-run automated checks, capture evidence, and close with steward approval.
5. **Learn:** Update Golden Rules, guides, or automation to prevent recurrence.

## Automation Hooks
- Integrate drift findings with the adoption dashboard for full visibility.
- Send AI copilots the structured drift report so they can draft remediation PRs with guardrails.
- Tag incidents with pattern IDs for better reporting and compliance attestations.
