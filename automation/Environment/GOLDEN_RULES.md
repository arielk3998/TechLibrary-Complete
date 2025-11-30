# Environment Setup Golden Rules

1. **Everything as code.** No manual console changes; every modification flows through versioned IaC or automation scripts.
2. **Least privilege defaults.** Access policies start restrictive; approvals are required to elevate and must auto-expire.
3. **Secrets never local.** Use managed secret stores with rotation; forbid embedding secrets in scripts or variables files.
4. **Idempotent pipelines.** Provisioning scripts must be rerunnable without side effects or orphaned resources.
5. **Verified artifacts only.** Images, AMIs, and containers originate from signed pipelines with SBOM scans attached.
6. **AI is advisory.** Copilot-generated commands must run in dry-run mode first and be reviewed before applying.
7. **Audit or rollback.** Every change logs who/what/why and has an automated rollback path tested at least quarterly.
