# Template Release Readiness Checklist

Use this before cutting a new template version.

## Verification
- [ ] All automated tests green across supported platforms.
- [ ] Sample deployment executed in staging with synthetic traffic.
- [ ] Backward compatibility validated (upgrade path docs updated).
- [ ] CVE scan report attached with remediation notes.

## Documentation
- [ ] CHANGELOG entries with upgrade instructions and breaking changes.
- [ ] README + quickstart updated with new capabilities.
- [ ] Architecture diagrams and feature matrices refreshed.

## Tooling
- [ ] Starter repository tags pushed; package archives signed.
- [ ] Dev container / Codespaces definition validated.
- [ ] IaC modules versioned and published to registries.

## Communications
- [ ] Release announcement drafted (email, Teams/Slack, portal).
- [ ] Template catalog metadata updated (version, verification date, owners).
- [ ] Support + success teams briefed on new defaults and migration needs.
