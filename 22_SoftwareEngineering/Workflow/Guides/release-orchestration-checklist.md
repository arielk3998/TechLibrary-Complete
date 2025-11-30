# Release Orchestration Checklist

Use this checklist for scheduled and on-demand releases.

## Pre-Release
- [ ] Change list finalized with owners and rollback steps.
- [ ] Risk scores reviewed; high/critical items confirmed with CAB.
- [ ] Observability + alerting validated for new features.
- [ ] Communication plan drafted (customers, support, leadership).
- [ ] Feature flags, config toggles, or migration scripts rehearsed in staging.

## Execution
- [ ] Runbook printed or shared in bridge channel.
- [ ] Entry criteria confirmed (no open P0s, capacity available).
- [ ] Capture start timestamp and designate a scribe.
- [ ] Perform canary/shadow rollout with real-time KPI monitoring.
- [ ] Document decisions, blockers, and deviations in the ticket.

## Post-Release
- [ ] Verify KPIs + error budgets for 24h.
- [ ] Close communication loop (status page, customer notices).
- [ ] File follow-up tasks for debt/cleanup.
- [ ] Update release calendar + telemetry dashboards.
- [ ] Schedule retro for high/critical releases within 3 business days.
