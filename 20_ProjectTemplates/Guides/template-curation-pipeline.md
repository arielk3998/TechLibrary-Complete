# Template Curation Pipeline

Defines the automated flow for building, validating, and publishing project templates.

## Stages
1. **Source Sync** – Pull upstream framework/tool releases; update dependency lockfiles.
2. **Scaffold Build** – Regenerate boilerplate using Yeoman/Plop/Nx generators; ensure idempotency.
3. **Policy Enforcement** – Run linting, license scanning, IaC policies, secret scanning.
4. **Verification** – Execute unit/integration tests, infrastructure smoke tests, cost guardrails, performance benchmarks.
5. **Packaging** – Produce release artifacts (zip/tar, starter repo, container images) and metadata JSON.
6. **Catalog Publish** – Update template registry, docs, and announcement channels.

## Automation Notes
- Use GitHub Actions or Azure DevOps multi-stage pipelines with required approvals for production publish.
- Tag runs with template ID + version; store artifacts in immutable buckets.
- Provide `pipeline.md` inside each template to describe how to rerun or customize the flow.

## Observability
- Emit metrics for pipeline duration, failure rate by stage, policy violations, and time-to-publish after upstream release.
- Automatically open issues when verification fails; assign to template owner rotation.
