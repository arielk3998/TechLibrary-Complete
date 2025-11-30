# OAuth2 / OIDC Hardening Guide

## Threats to Track
- Token replay via intercepted bearer tokens
- Authorization code interception or PKCE downgrades
- Scope escalation through misconfigured clients
- Token leakage in logs, URLs, or browser storage

## Controls Checklist
1. Enforce PKCE (S256) for all public/confidential clients.
2. Rotate client secrets via automation; disable unused clients quickly.
3. Issue short-lived access tokens (<5m) and rely on refresh tokens bound to device + IP reputation.
4. Require sender-constrained tokens (DPoP or mTLS) for high-risk APIs.
5. Validate `aud`, `iss`, `exp`, `iat`, and `nonce` on every request; reject clock skew >2m.
6. Map scopes to least-privilege roles; audit grants monthly.
7. Store tokens in HTTP-only Secure SameSite=strict cookies when possible; never localStorage.
8. Propagate end-to-end trace IDs so auth failures align with SIEM detections.

## Telemetry & Response
- Emit metrics: token issuance rate, failed auth per client, refresh token reuse, consent revocations.
- Alert on anomalies: spikes in invalid_grant, repeated 401s from single IP, refresh token reuse attempts.
- Document revocation runbook referencing RFC 7009 endpoints.
