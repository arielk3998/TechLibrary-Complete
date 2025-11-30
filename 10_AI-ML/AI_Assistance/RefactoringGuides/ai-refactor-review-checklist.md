# AI Refactor Review Checklist

Use this checklist when assistants propose structural code changes.

## Scope
- Enumerate modules/files touched and confirm architectural boundaries respected.
- Verify dependency graph changes (new libs, removed packages) and license impact.

## Safety Checks
1. All unit/integration tests touching the refactored surface run and pass.
2. Runtime configs (feature flags, environment variables) updated consistently.
3. Observability instrumentation preserved (metrics, logs, traces, alerts).
4. Backward compatibility documented; migrations include rollback steps.

## Human Review Prompts
- Ask the assistant to explain how state is preserved between old/new implementations.
- Require a risk ledger entry for each behavioral change with owners + mitigation status.

## Post-Merge Tasks
- Schedule a shadow traffic or dual-write phase to validate behavior.
- Monitor KPIs (latency, error budget consumption) for at least 48 hours.
- Capture lessons learned in the assistant’s evaluation notebook.
