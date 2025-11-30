# Auto-Update Rollback Runbook

1. **Pre-release Requirements**
   - Publish `release.json` (Electron) or `tauri-updater.json` with staged channels (canary, beta, stable).
   - Host rollback builds (N-1, N-2) with matching signatures and notarization tickets.
2. **Detection**
   - Monitor crash-free users, install success rate, and code-sign verification errors in real time.
   - Define automatic rollback triggers (e.g., >2% crash spike, >1% install failure, security advisory).
3. **Execution**
   - Freeze rollout percentage in update server configuration.
   - Update channel manifest to point to rollback build; push updated release notes calling out the rollback reason.
   - Notify support + status page, referencing incident ID.
4. **Validation**
   - Re-run smoke tests listed in `desktop-release-review-template.md` on the rollback build.
   - Audit telemetry to confirm rollout reversal before resuming deployments.
