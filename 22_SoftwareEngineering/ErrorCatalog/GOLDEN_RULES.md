# Error Database Golden Rules

1. **Privacy first.** Mask customer data and secrets before importing logs or stack traces.
2. **One owner per error.** Every catalog record lists a DRI with escalation path and fallback.
3. **Evidence or it didn’t happen.** Detection signal, timeline, and telemetry links are mandatory for each entry.
4. **Mitigation tracked to closure.** Each error tracks status (open, mitigated, permanent fix) with verification notes.
5. **No silent reclassifications.** Severity or taxonomy changes require review board approval and audit trail.
6. **AI suggestions reviewed.** Copilot-generated correlations or fixes must be peer-reviewed prior to production changes.
7. **Sunset with backlinks.** When errors are merged or retired, cross-link successor IDs and document rationale.
