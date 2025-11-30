# Security Reference Hub

_Last updated: 2025-11-28_

## Purpose
Provide battle-tested guidance to design, implement, and audit secure systems across identity, application security, infrastructure hardening, and threat detection. Everything here maps to MITRE ATT&CK tactics, OWASP guidance, and NIST controls so teams can trace requirements to concrete artifacts.

## Domains & Folders
| Area | What lives here | Key Paths |
| --- | --- | --- |
| Application Security | OWASP Top Ten, ASVS, secure coding playbooks, threat modeling templates | `09_Security/OWASP`, `09_Security/SecureCoding` |
| Identity & Access | OAuth/OIDC, RBAC matrices, PAM runbooks | `09_Security/Authentication` |
| Cryptography | TLS guidance, key management, envelope encryption examples | `09_Security/Cryptography` |
| Compliance & Frameworks | NIST CSF, CIS benchmarks, ISO/NIST references | `09_Security/NIST`, `_META/04_Standards` |
| Threat Intelligence | MITRE ATT&CK matrices, detection rules, purple-team exercises | `09_Security/MITRE`, `08_DevOps/Monitoring` |

## How to Use
1. **Baseline requirements** with OWASP ASVS + NIST controls.
2. **Design countermeasures** using MITRE ATT&CK mapping: pick tactics, list detections, define playbooks.
3. **Implement & validate** with secure coding checklists, IaC policies, and CI security scans.
4. **Monitor & respond** leveraging Alertmanager/Grafana dashboards plus runbooks referencing MITRE.

## Contribution Checklist
- When adding a new standard, update `_META/RESOURCE_MANIFEST.json` and log verification in `_META/UPDATE_LOG.md`.
- Document mitigations/runbooks in `SecureCoding/` or `Authentication/` with cross-links to relevant OWASP/MITRE sections.
- Archive superseded specs (e.g., older OWASP versions) via `ArchiveIndex.md` and move files to `09_Security/Archive/`.

## Outstanding Needs
- Add secure architecture decision records (ADRs) describing auth flows, key rotation, and threat models.
- Mirror additional references (CIS Benchmarks, SANS incident response) to complete the resource quota for cloud/infrastructure security.
- Flesh out detection-as-code examples (Sigma, KQL) and tie them to MITRE coverage tables.

Follow `09_Security/GOLDEN_RULES.md` to ensure every change maintains the security posture.
