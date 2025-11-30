# API Security Checklist

- **Authentication:** Require OAuth2/OIDC with short-lived tokens; disallow anonymous write operations; enforce TLS mutual auth for service-to-service calls.
- **Authorization:** Implement scope + claim checks per endpoint; log decisions; enforce rate limits per client + IP.
- **Input validation:** Enforce schemas (JSON Schema/Proto) before hitting business logic; reject unexpected fields; canonicalize encoded data.
- **Data protection:** Mask sensitive payloads, avoid returning secrets in responses, encrypt PII at rest; enable HTTP security headers (CSP, HSTS).
- **Error handling:** Return generic problem-details responses; map internal codes for triage; never leak stack traces or SQL details.
- **Logging & monitoring:** Correlate requests via trace IDs; capture auth outcomes; send anomalies to SIEM mapped to MITRE techniques.
- **Testing:** Automate SAST/DAST/fuzzing; include negative cases such as replay, broken object level authorization (BOLA), and injection attempts.
- **Change control:** Document threat model updates in ADRs; require peer review for policy changes; run regression suites before deploy.
