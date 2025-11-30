# Code Signing Incident Playbook

1. **Containment**
   - Revoke compromised certs via issuing CA portals (DigiCert, Apple, Microsoft) within 15 minutes.
   - Disable all auto-update endpoints and remove affected manifests (`latest.yml`, appcast) from CDN.
2. **Assessment**
   - Identify builds signed with the compromised key (hash list) and notify store partners (Microsoft Store, Mac App Store, Steam) within 1 hour.
   - Scan crash/telemetry feeds for suspicious versions pulled after the compromise window.
3. **Eradication**
   - Rotate HSM-stored keys; require dual approval for new CSR submissions.
   - Rebuild and resign latest GA + rollback versions; document provenance in `_META/reports/desktop/incidents/`.
4. **Recovery**
   - Publish remediation update and re-enable update channels gradually (10% → 50% → 100%) with monitoring gates.
5. **Postmortem**
   - File an RCA in `Guides/desktop-release-review-template.md`, attach CA communication logs, and track action items in the risk ledger.
