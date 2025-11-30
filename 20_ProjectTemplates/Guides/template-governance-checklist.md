# Template Governance Checklist

Run this checklist before publishing or promoting a template.

## Security & Compliance
- [ ] Dependencies pinned and scanned (SCA, license compliance).
- [ ] Secrets stored in vault references; sample `.env` files contain placeholders only.
- [ ] Default authz/authn configuration documented, MFA enforced where applicable.
- [ ] Data residency and logging settings documented.

## Reliability & Operations
- [ ] Observability stack (logs, metrics, traces) wired to default collectors.
- [ ] Health probes, readiness/liveness checks, and scaling configs defined.
- [ ] Runbook references (deploy, rollback, incident response) included.

## Developer Experience
- [ ] `README` covers setup, commands, environment matrix, and troubleshooting.
- [ ] `CONTRIBUTING.md` explains branching strategy, testing expectations, and PR process.
- [ ] Sample data or mocks provided for local testing.

## Governance
- [ ] Template registered in catalog with owner, SLA, verification date.
- [ ] Telemetry hook configured to capture clone/init metrics.
- [ ] Deprecation policy defined (notice period, migration guide).
- [ ] AI usage disclosures included if any scaffolding generated via AI.
