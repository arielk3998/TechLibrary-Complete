# DevOps & CI/CD Reference

_Last updated: 2025-11-28_

## Mission
Equip engineers with everything required to design, ship, and operate resilient software systems: repeatable pipelines, secure infrastructure as code, observability, and day-2 operations playbooks.

## Capabilities
| Area | What to deliver | Key Folders |
| --- | --- | --- |
| Pipelines & Release Automation | Multi-stage CI/CD (build → test → deploy), artifact promotion, rollback guardrails | `08_DevOps/CICD`, `08_DevOps/Automation` |
| Containers & Runtime | Dockerfiles, Compose stacks, network policies, image hardening | `08_DevOps/Containers`, `08_DevOps/Docker` |
| Infrastructure as Code | Terraform/Helm/Kubernetes resource definitions with policy controls | `08_DevOps/IaC`, `08_DevOps/Orchestration` |
| Observability & SRE | Metrics, logging, tracing, alerting, SLO workflows | `08_DevOps/Monitoring`, `08_DevOps/Observability` |
| Platform Operations | Incident response, release checklists, playbooks for scaling, cost + capacity | `08_DevOps/Infrastructure`, `08_DevOps/Orchestration`, `_META/reports` |

## Quick Start
1. **Clone a pipeline template** from `20_ProjectTemplates` (Web/API/Data) and adapt the GitHub Actions workflow to your repo.
2. **Define infrastructure** using Terraform modules + Helm charts; store in `08_DevOps/IaC` with environment overlays.
3. **Instrument services** by enabling OpenTelemetry exporters, Prometheus scraping, and Grafana dashboards (see Monitoring & Observability folders).
4. **Set SLOs and alerts** using the SRE workbook plus Alertmanager rules already mirrored locally.
5. **Automate checks**: run `_Tools/automation/validate-matrices.ps1` before merges to ensure resources stay fresh and coverage remains 100%.

## Resource Map
- **Automation & CICD:** GitHub Actions docs, caching strategies, DevOps playbooks for .NET and polyglot repos.
- **Containers & IaC:** Docker best practices, Compose reference, Terraform + Kubernetes docs, Helm chart standards.
- **Monitoring/Observability:** Prometheus (histograms, exporters, recording and alerting rules), Grafana, Loki, Jaeger, OpenTelemetry specs.
- **Operations:** Google SRE book, deployment strategies, incident response references.

Use `08_DevOps/ResourceIndex.md` for canonical links and metadata; update checksums via `_META/RESOURCE_MANIFEST.json` when refreshing any download.

## AI Collaboration Guidelines
- **Prompt grounding:** Supply resource paths (e.g., `08_DevOps/CICD/github-actions-docs-home.html`) so the assistant cites local mirrors instead of the public internet.
- **Validation:** After receiving AI-generated YAML or Terraform, run `terraform validate`, `kubectl apply --dry-run=client`, or `act` for GitHub Actions to ensure syntax fidelity.
- **Safety:** Ask for threat modeling of pipelines (secrets handling, dependency pinning) before execution; store the review in PR templates.

## Open Actions for 100% Completion
- Capture runbooks for on-call, incident command, and hotfix releases under `08_DevOps/Infrastructure`.
- Add per-environment overlay examples (dev/stage/prod) for Terraform and Helm.
- Mirror at least one reference pipeline per stack (web API, data pipeline, ML) under `20_ProjectTemplates` and reference them here.
- Document metrics/alert maturity levels and tie them to SLO dashboards.

Keep this README updated whenever new resources or templates land so the coverage telemetry reflects reality.
