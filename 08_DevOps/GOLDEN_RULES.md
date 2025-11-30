# DevOps Golden Rules

1. **Pipelines are code:** version-control every CI/CD workflow, Terraform module, Helm chart, and alert definition; changes require PR review + automated validation.
2. **Promote artifacts, not source:** build once, store immutable images/packages, and deploy the exact artifact across environments to prevent drift.
3. **Secrets never touch logs:** use managed secret stores (Key Vault, SSM, Vault) and redaction middleware; enforce `set -o nounset`/`set -o errexit` in scripts.
4. **Observability is default-on:** instrument services with metrics, traces, and logs before exposing them to traffic; every alert must map to a documented runbook.
5. **Rollback is a first-class path:** ensure every deployment strategy (blue/green, canary, progressive delivery) includes an automated rollback trigger and verification tests.
6. **Infrastructure parity:** CI, staging, and production environments share the same IaC modules with only data inputs differing; detect drift via scheduled `terraform plan` or `kubectl diff`.
7. **Least privilege automation:** pipeline service principals only own the resources they manage; rotate credentials on a schedule and audit via IAM reports.
8. **Chaos and load rehearsals:** regularly run synthetic load + failure drills (e.g., pod eviction, region failover) to validate runbooks and ensure error budgets are enforced.
