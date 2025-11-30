# API Contract Governance Matrix

| Contract Type | Owner | Review Cadence | Required Artifacts | Automation |
| --- | --- | --- | --- | --- |
| Public REST | API Platform | Quarterly | OpenAPI spec, changelog, deprecation plan | Spectral ruleset, breaking-change CI |
| gRPC/Internal | Service Owners | Release | Proto diff report, backward-compat tests | Buf breaking-change checks |
| Events/Schemas | Data Platform | Monthly | Schema registry entry, evolution policy | Schema compatibility CI |

## Notes
- Every change must announce SLA impacts.
- Document exception approvals in `standards-exception-register.md` with expiry dates.
