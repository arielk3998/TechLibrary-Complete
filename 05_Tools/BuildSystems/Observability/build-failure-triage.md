# Build Failure Triage Template

Use this template when a build fails repeatedly or flakes across pipelines.

## 1. Classify the failure
- **Infra**: runner offline, disk full, credential errors.
- **Deterministic**: compile/link failure, missing dependency.
- **Flaky**: timing-sensitive test, remote exec timeouts, cache races.

## 2. Gather artifacts
- Bazel: export BEP JSON, `.bazel-profile`, and sandbox logs.
- Gradle: capture Build Scan URL, `--stacktrace`, and `.gradle/build-scan-data`.
- GitHub Actions: download workflow logs and artifact bundles.

## 3. Analyze signals
| Signal | Tool | Notes |
| --- | --- | --- |
| Critical path stage | Bazel `analyze-profile` | Identify if failure occurs before/after cache fetch. |
| Cache hit/miss | Remote cache metrics | Low hits may indicate configuration drift. |
| Test flake stats | Flaky test annotator | Track retry success rate. |

## 4. Containment
- Freeze merges for impacted repo if >5% builds fail.
- Redirect traffic to backup cache or disable remote exec if sandbox corruption suspected.
- Roll back last toolchain change if failure correlates with image digest.

## 5. Root cause + follow-ups
- Document cause, blast radius, and remediation steps in the incident tracker.
- Add regression tests or observability panels to catch recurrence.
- Update `GOLDEN_RULES` if we uncovered a new anti-pattern.

## References
- Bazel Build Event Protocol: https://bazel.build/run/bep
- Gradle Build Scan docs: https://docs.gradle.com/build-scan-plugin/
- GitHub Actions build logs: https://docs.github.com/en/actions/monitoring-and-troubleshooting-workflows
