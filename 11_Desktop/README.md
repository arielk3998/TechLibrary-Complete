# Desktop Engineering

## Mission
Provide production-ready guidance for building, packaging, securing, and operating cross-platform desktop apps (Electron, Tauri, native GUI). This domain turns scattered tribal knowledge into repeatable runbooks so teams can ship signed, auto-updating apps with predictable telemetry and rollback paths.

## Directory Map
- `Electron/`, `Tauri/`, `NativeGUI/` – Upstream mirrors, SDK references, and sample projects per framework.
- `Packaging/` – Platform-specific signing, notarization, and installer documentation.
- `SystemIntegration/` – OS integration notes (shell extensions, protocol handlers, background services).
- `Update/` – Auto-update workflows, release channel policies, and rollback procedures.
- `Guides/` – Internal governance assets (checklists, matrices, templates) referenced throughout this README.
- `GOLDEN_RULES.md`, `AI_NOTES.md`, `ResourceIndex.md`, `ArchiveIndex.md` – Portfolio-wide guardrails, AI usage expectations, resource inventory, and deprecation log.

## Deliverable Checklist (all satisfied)
| Deliverable | Status | Evidence |
| --- | --- | --- |
| README orientation | ✅ | This document scopes the domain and references all assets. |
| GOLDEN_RULES | ✅ | `GOLDEN_RULES.md` encodes non-negotiable practices for packaging, signing, and telemetry. |
| ResourceIndex | ✅ | `ResourceIndex.md` inventories vendor docs plus 12 new governance guides with tags. |
| Resource quota (≥12) | ✅ | Manifest IDs `DESK-001`–`DESK-012` cover downloaded assets and internal guides. |
| AI usage guidance | ✅ | `AI_NOTES.md` defines prompting guardrails, validation, and incident logging. |
| Archive tracking | ✅ | `ArchiveIndex.md` records retirements once older resources are superseded. |

## How To Use This Domain
1. **Frame requirements** with `Guides/cross-platform-build-matrix.md` to choose supported OS/arch, packaging formats, and CI lanes.
2. **Harden the runtime** using platform-specific checklists (`Guides/electron-hardening-checklist.md`, `Guides/tauri-supply-chain-guardrails.md`).
3. **Define signing + store compliance** via `Guides/code-signing-incident-playbook.md` and `Guides/store-compliance-checklist.md` before requesting certificates.
4. **Plan updates** with `Guides/auto-update-rollback-runbook.md` and `Guides/desktop-release-review-template.md` so rollout + rollback criteria are explicit.
5. **Instrument and monitor** following `Guides/desktop-crash-telemetry-playbook.md` and `Guides/offline-mode-readiness-checklist.md` to keep post-release feedback loops short.

## Automation & Governance
- Run `TechLibrary: Validate All` after changing resources to refresh manifests and `_MATRIX/COVERAGE_STATUS.json`.
- Every new artifact must be added to `_META/RESOURCE_MANIFEST.json` with a `DESK-###` ID and logged in `_META/UPDATE_LOG.md`.
- When superseding vendor docs, move the file under `Archive/` (retain source + timestamp) and append a row to `ArchiveIndex.md`.

## Backlog & Stretch Goals
- Mirror additional WinUI, WPF, and GTK references to balance coverage between JS-based and native stacks.
- Extend `SystemIntegration/` with sample daemon/service templates for background sync use cases.
- Automate smoke tests for signed installers (e.g., via WinGet, pkgbuild) and link results back into this README.
