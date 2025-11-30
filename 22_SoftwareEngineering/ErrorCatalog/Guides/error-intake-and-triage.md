# Error Intake & Triage Guide

## Objectives
- Ensure every production error is logged with consistent metadata within 24 hours.
- De-duplicate signatures using deterministic and heuristic checks.
- Route records to the correct owners with SLA-based escalations.

## Intake Workflow
1. **Capture Context:** Service, environment, severity, customer impact, detection signal, and timestamps.
2. **Enrich:** Pull logs, traces, feature flags, and recent deploys automatically.
3. **Classify:** Apply taxonomy (platform, application, data, dependency) and map to compliance tags.
4. **Deduplicate:** Compare stack traces, error markers, and telemetry fingerprints before creating new IDs.
5. **Assign:** Auto-route to owning team based on service registry; confirm acceptance.

## Triage Checklist
- Severity confirmed by customer/business impact metrics.
- Detection signal documented (alert ID, dashboard link, log query).
- Owner and deputy assigned with contact info.
- Mitigation status recorded (workaround, rollback, hotfix, pending).
- Follow-up tasks created in issue tracker with due dates.

## Automation Tips
- Use similarity hashing for stack traces to flag duplicate candidates.
- Integrate CI/CD metadata so recent changes surface prominently.
- Feed triage data to AI copilots for duplicate detection suggestions (guarded by AI notes).
