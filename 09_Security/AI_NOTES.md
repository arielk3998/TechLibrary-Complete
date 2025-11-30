# AI Usage Notes — Security Domain

## Provide Context
- Specify threat model (e.g., web API, mobile backend, Kubernetes cluster) and compliance drivers (PCI, SOC2, HIPAA).
- Reference local resources directly: `09_Security/OWASP/owasp-top-ten.html`, `09_Security/NIST/NIST_CSF_2.0.pdf`, `09_Security/MITRE/attack-enterprise-matrix.html`.

## Verification Workflow
1. **Static analysis:** run Semgrep, CodeQL, or language-specific linters on AI-generated code; enforce OWASP ASVS compliance checks.
2. **Dynamic tests:** execute ZAP/Burp/DAST scans for web flows, fuzz inputs, and capture reproducible evidence.
3. **IaC policies:** verify Terraform/Kubernetes suggestions against OPA/Conftest rules; ensure security groups and RBAC follow least privilege.
4. **Threat modeling:** require assistants to list STRIDE threats + mitigations; store the model with the feature documentation.

## Guardrails
- Reject advice that disables security controls (e.g., turning off TLS validation, skipping CSRF tokens) unless temporary and documented with rollback.
- Demand explicit key management guidance; no `openssl rand -base64` inline secrets.
- Ensure detection recommendations tie to MITRE techniques with alert thresholds and runbook references.

## Deliverable Formats
- ADRs, risk registers, policy-as-code snippets, sigma queries, and mitigation tables referenced from `09_Security/README.md`.
- When generating automation (scripts, workflows), require logging + audit trail instructions.

Capture final AI decisions in `09_Security/notes/` with timestamp + author for auditability.
