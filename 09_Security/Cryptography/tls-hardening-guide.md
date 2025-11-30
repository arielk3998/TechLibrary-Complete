# TLS Hardening Guide

## Defaults
- TLS 1.3 everywhere; allow TLS 1.2 only for legacy integrations with monitored exceptions.
- Prefer AEAD cipher suites (`TLS_AES_128_GCM_SHA256`, `TLS_CHACHA20_POLY1305_SHA256`).
- Enforce ECDHE key exchange with P-256 or X25519 curves.

## Server Checklist
1. Automate certificate issuance via ACME; rotate every 60 days.
2. Enable OCSP stapling and set `must-staple` for critical services.
3. Issue distinct certificates per environment; pin via SPKI hash in mobile apps.
4. Configure `HSTS preload` with includeSubDomains after dry run.
5. Disable renegotiation, compression, and weak ciphers; set minimum DH parameter size 2048 bits.
6. Log TLS handshake metrics (protocol, cipher, SNI) for anomaly detection.

## Client Validation
- Verify hostname, SAN, and EKU; fail closed.
- Implement certificate pinning with safe fallback + kill switch.
- Support mutual TLS for service-to-service traffic; store client certs in HSM-backed keystores.

## Monitoring
- Track expiring certs (<=14 days), handshake failures, downgrade attempts.
- Run automated scanners (sslyze, testssl) weekly; file tickets for regressions.
