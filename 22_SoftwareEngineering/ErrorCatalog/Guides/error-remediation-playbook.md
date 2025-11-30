# Error Remediation Playbook

## Stages
1. **Stabilize:** Activate runbooks, feature flags, or rollbacks to restore service.
2. **Diagnose:** Build fault trees, review logs/traces, and replicate in test harness.
3. **Fix:** Implement code/config changes plus automated tests that fail without the fix.
4. **Validate:** Run regression suites, chaos experiments, and security scans.
5. **Prevent:** Update guardrails (alerts, linting, policy checks) and document learnings.

## Roles
- **Incident Commander:** Owns coordination and communications.
- **Error Owner:** Drives technical diagnosis and fix plan.
- **SRE/Platform:** Ensures infrastructure stability and telemetry accuracy.
- **Product/Customer:** Communicates business impact and customer updates.

## Checklists
- Remediation issue includes hypothesis, fix tasks, owner, and ETA.
- Rollout plan with canaries, metrics, and rollback criteria is approved.
- Permanent fix linked to code review ID plus test evidence.
- Post-fix monitoring window defined; alerts tuned if noise observed.

## Tooling Hooks
- Template ensures every remediation PR references the error ID and severity.
- Automation enforces addition of regression tests or explains exemption.
- Telemetry dashboards show pre vs. post-fix metrics for verification.
