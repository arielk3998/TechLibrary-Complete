# Security Golden Rules

1. **Secure-by-default:** all templates and code samples enable TLS, MFA, and least privilege without extra flags.
2. **Explicit trust boundaries:** document every data flow crossing trust zones; untrusted input must be validated, sanitized, and logged.
3. **Secrets never hard-coded:** use managed secret stores, short-lived credentials, and enforce secret scanning in CI.
4. **Defense in depth:** layer WAF, API gateways, network policies, host hardening, and application controls; no single control is sufficient.
5. **Continuous verification:** run SAST/DAST/IAST + dependency scanning on every merge; block releases on critical findings until risk accepted in writing.
6. **Key hygiene:** rotate keys/certs on a schedule, maintain revocation plans, and store audit evidence of last rotation.
7. **Logging with purpose:** log security events with trace IDs, forbid sensitive data, and ensure alerts map to runbooks referencing MITRE tactics.
8. **Zero trust mindset:** authenticate and authorize every request, even inside the network; adopt policy-as-code for IAM boundaries.
9. **Incident readiness:** tabletop exercises quarterly, with runbooks stored locally and postmortems added to `_META/reports`.
