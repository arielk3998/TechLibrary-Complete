# Desktop Crash & Telemetry Playbook

- Standardize crash symbol upload pipelines per platform (WinDbg, Breakpad, PLCrashReporter) and automate after every build.
- Normalize telemetry schema fields: `session_id`, `app_version`, `release_channel`, `os_version`, `arch`, `gpu`, `locale`.
- Redact PII before export; enforce schema validation via JSON Schema tests in CI.
- Route fatal crashes to PagerDuty within 5 minutes; warn-level issues file Jira tickets with owners.
- Store raw dumps for 30 days max; scrub + aggregate beyond that to meet privacy commitments.
- Attach telemetry dashboards to `desktop-release-review-template.md` for each GA release.
