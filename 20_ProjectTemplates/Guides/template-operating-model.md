# Template Operating Model

## Roles
- **Template Owner:** Maintains repo, backlog, and verification schedule.
- **Governance Board:** Reviews proposals, ensures compliance, approves deprecations.
- **Platform Engineering:** Supplies shared modules (CI workflows, IaC) and security scanners.
- **Telemetry Analyst:** Tracks adoption, issues, and upgrade cadence.

## Lifecycle
1. **Proposal** – Capture use case, target stack, compliance requirements.
2. **Design Review** – Align on architecture, dependencies, and migration stories.
3. **Implementation** – Build template repo with docs, scripts, automation.
4. **Certification** – Run security, performance, cost, and reliability checks.
5. **Publish** – Tag release, update catalog, announce availability.
6. **Operate** – Monitor usage, respond to issues, schedule refreshes.
7. **Sunset** – Provide migration path, archive repo, remove from catalog.

## Governance
- Quarterly health reviews covering dependencies, CVEs, telemetry.
- Mandatory CODEOWNERS + branch protection enforcing reviews.
- Versioned changelog with semantic versioning; patch/minor/major semantics documented.
- Link each template to organization-wide controls (SOC2, PCI, HIPAA) where applicable.
