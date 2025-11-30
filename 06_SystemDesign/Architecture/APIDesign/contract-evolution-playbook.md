# Contract Evolution Playbook

## Workflow
1. **Propose change**: raise ADR + OpenAPI diff; tag consumers.
2. **Compatibility scan**: run contract tests against known clients; auto-generate SDK diff.
3. **Release plan**: define beta window, sunset date, migration guide.
4. **Telemetry**: log request counts per version to confirm adoption.

## Change categories
- **Additive** (fields/operations): default safe; update docs and SDKs.
- **Behavioral** (error codes, pagination semantics): require feature flags + dual writes.
- **Breaking** (type changes, removal): schedule 90-day deprecation with broadcast notifications.

## Tooling
- Use `oasdiff`, `buf breaking`, or `prototool` for automated checks.
- Maintain compatibility matrices mapping clients → supported versions.

## Rollback
- Keep previous schema deployable for ≥1 release cycle; store migration scripts to revert data transformations.

## References
- OpenAPI Initiative change guidelines
- Google API Improvement Proposals (AIPs)
