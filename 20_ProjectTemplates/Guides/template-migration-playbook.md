# Template Migration Playbook

Help existing projects adopt the latest template without rewriting from scratch.

## Phases
1. **Assessment** – Inventory current stack, dependencies, and customizations; map to template deltas.
2. **Gap Analysis** – Identify files/configs that differ from baseline; categorize as must-merge vs optional.
3. **Planning** – Define migration strategy (big bang vs phased), testing approach, and rollback plan.
4. **Execution** – Apply template updates via patch files or `template sync` automation; run full test suite.
5. **Validation** – Perform load/security tests, verify observability, update documentation.
6. **Sign-off** – Capture approvals, update template origin metadata, schedule follow-up review.

## Tooling
- Provide CLI to apply template changes as git commits with clear conflict markers.
- Auto-generate migration guides from diff + changelog.
- Offer AI pair-programming prompts to help resolve conflicts while citing policy requirements.

## Metrics
- Migration lead time, % automated merge, regression rate, number of manual interventions per template release.
- Track adoption progress and report blockers to the governance board.
