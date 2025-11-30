# Environment Hardening Checklist

## Identity & Access
- MFA enforced for console + CLI; service principals scoped to least privilege.
- Break-glass accounts stored in vault with rotation and alerting on use.

## Network & Perimeter
- Default deny security groups/firewalls; explicit allowlists per service.
- Private subnets for data, bastion access with session recording.

## Data & Secrets
- Encryption at rest + in transit with managed keys; key rotation policy documented.
- Secrets managed via vault/KMS only; no plaintext in state files or logs.

## Compute & Containers
- Base images built from hardened pipeline with CVE scanning.
- Host-level logging, EDR, and compliance agents installed.

## Observability & Compliance
- Metrics/logs/traces wired to central observability stack with retention policies.
- Compliance scans (CIS, PCI, HIPAA) scheduled; results stored centrally.

## Validation Steps
- Run automated script `env-hardening-verify.ps1` (or equivalent) and attach report.
- Capture evidence (screenshots, scan IDs) for audit packages.
- Sign-off from security engineering before environment enters service.
