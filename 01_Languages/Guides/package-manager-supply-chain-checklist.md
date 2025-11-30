# Package Manager Supply-Chain Checklist

Mitigate dependency tampering risks for npm, pip, NuGet, Cargo, Maven, and Go modules.

## Intake
- Require provenance attestations (Sigstore/Rekor) for all transitive deps.
- Mirror artifacts into internal registry before allowing production use.
- Deny packages with known typosquat indicators unless approved.

## Verification steps
1. Enable `npm audit --production`, `pip-audit`, `cargo audit`, `mvn versions:display-dependency-updates` in CI.
2. Enforce semantic version ranges (`~` or `^`) only when owner signs off on auto-upgrades.
3. Generate SBOM (CycloneDX) per build and archive to `_META/reports/`.

## Response
- If a registry breach occurs, rotate tokens, rebuild lockfiles, and re-verify checksums.
- Document incident postmortem in `09_Security/IncidentResponse` and update this checklist.
