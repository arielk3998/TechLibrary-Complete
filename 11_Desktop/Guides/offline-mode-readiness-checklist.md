# Offline Mode Readiness Checklist

- [ ] Inventory all network calls during first-launch and steady-state; categorize as blocking vs. best-effort.
- [ ] Provide cached help/docs, localization packs, and license files bundled with the installer.
- [ ] Queue mutations (uploads, telemetry) locally using encrypted stores; include retry + expiration policies.
- [ ] Expose offline status in the UI along with last-sync time.
- [ ] Document manual recovery steps for corrupted caches.
- [ ] Run chaos tests by severing connectivity mid-update and mid-critical flow; log results in `_META/reports/desktop/offline-tests.md`.
