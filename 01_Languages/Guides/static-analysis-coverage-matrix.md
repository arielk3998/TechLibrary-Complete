# Static Analysis Coverage Matrix

Ensure static analyzers are mapped to codebases with measured coverage.

| Analyzer | Language(s) | Blocking Rules | Coverage Target |
| --- | --- | --- | --- |
| CodeQL | C/C++, C#, Go, Java, JS/TS, Python | Security + quality | 90% repositories onboarded |
| Infer | Java, C, C++ | Null safety, concurrency | Critical Android/backend repos |
| Semgrep | Polyglot | Custom rulesets | 100% services with network exposure |
| SonarQube | Java, C#, Kotlin | Reliability + hotspots | All Core languages |

## Execution cadence
- Nightly deep scans for trunk, PR-level incremental scans.
- Track findings in `_META/reports/static-analysis.csv` with SLA fields.

## Gap closure
- Repos without analyzer coverage must file exception with remediation date.
- Automation ensures `resource_index` links to analyzer docs/configs.
