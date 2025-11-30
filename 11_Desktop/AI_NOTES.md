# AI Usage Notes – Desktop Engineering

## Prompt Construction
- Provide OS targets, packaging formats, signing authorities, and update channels when asking for build scripts.
- State IPC surface area (custom protocols, deep links, background services) so copilots can model threat boundaries.
- Include certificate chain details (EV cert, Apple Developer ID, Timestamp server) and expected auth methods for notarization uploads.

## Guardrails
- Demand explicit mention of hardened defaults: `contextIsolation`, `sandbox`, `allowlist` IPC, CSP headers, and auto-update signature checks.
- Reject code that stores secrets outside platform keychains or disables Gatekeeper/SmartScreen flows.
- Require AI output to link back to the runbooks in `Guides/` and cite which checklist was followed.

## Validation Workflow
1. Generate build artifacts inside CI containers defined in `Guides/cross-platform-build-matrix.md`.
2. Run signing/notarization dry-runs with placeholder certificates before touching production keys.
3. Execute smoke tests for installers and auto-update feeds using the cases listed in `Guides/auto-update-rollback-runbook.md`.
4. Capture crash + telemetry validation results and attach them to the `Guides/desktop-release-review-template.md` packet.

## Incident Playbook
- If signing fails or certificates are compromised, jump directly to `Guides/code-signing-incident-playbook.md`, revoke affected certs, and halt all update channels.
- For auto-update regressions, freeze the rollout percentage, publish the rollback build referenced in the runbook, and update the release note template immediately.
- Security triage for Electron/Tauri IPC issues must involve the secure coding board plus the OS platform owner before patches ship.
