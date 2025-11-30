# Pattern Lifecycle Operating Model

## Roles
- **Catalog Owner:** Curates roadmap, ensures metrics and review cadence, arbitrates conflicts.
- **Pattern Author:** Drafts problem statement, solution sketch, evidence, and rollout plan.
- **Review Board:** Cross-discipline panel (architecture, security, SRE, finance) that scores submissions.
- **Steward:** Assigned per domain to evangelize adoption, collect feedback, and trigger deprecation.

## Lifecycle Stages
1. **Intake:** Frame problem statement, constraints, telemetry goals, and draft ADR.
2. **Sandbox:** Build reference implementation plus synthetic workload tests and threat model.
3. **Review:** Run scorecard (quality, security, operability, cost) and record decision in ADR.
4. **Pilot:** Publish to limited teams with observability + rollback plans.
5. **Catalog:** Promote with final docs, version ID, and automation hooks.
6. **Sunset:** Archive, document successor, and monitor straggler remediation.

## Cadence & Governance
- Hold bi-weekly review boards with pre-read packets 48 hours in advance.
- Require telemetry snapshots (adoption %, regression counts, MTTR) each quarter per pattern.
- Tie compliance controls (e.g., PCI, HIPAA) to pattern metadata for automated policy checks.
- Store lifecycle metadata in the Resource Manifest to keep validation scripts honest.
