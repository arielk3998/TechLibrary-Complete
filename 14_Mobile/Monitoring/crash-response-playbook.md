# Crash Response Playbook

**Source of truth:** https://firebase.google.com/docs/crashlytics and https://developer.apple.com/documentation/xcode/analyzing-your-app-crash-reports

## Detection
- Monitor Crashlytics, App Store Connect metrics, and Play Console vitals for crash-free users and ANR rate.
- Set alert thresholds (e.g., crash-free sessions < 99.5%, ANR > 0.3%).

## Triage workflow
1. Identify top stack traces, device/OS combinations, and release versions.
2. Correlate with feature flags, backend incidents, or traffic spikes.
3. Reproduce locally or via device farm, capturing logs/symbolicated traces.

## Response
- Decide on hotfix vs. server-side mitigation (kill switch, remote config, feature rollback).
- Communicate status to support/marketing; update release dashboard.
- If store rollback needed, prepare expedited review (Apple) or staged rollout halt (Google).

## Post-incident
- Add regression tests or guard clauses.
- Document incident timeline and impact.
- Track mean time to detect (MTTD) and mean time to resolve (MTTR) for continuous improvement.
