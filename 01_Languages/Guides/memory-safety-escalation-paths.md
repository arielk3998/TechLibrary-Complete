# Memory Safety Escalation Paths

Document how teams escalate when undefined behavior, UB sanitizer hits, or CVEs surface in unsafe languages.

## Detection sources
- Compiler sanitizers (ASan, UBSan, MSan, TSan) running nightly.
- Crash dumps with signatures pointing to language runtimes.
- External advisories (RustSec, Go security, JVM CPU releases).

## Escalation tiers
| Tier | Trigger | Actions |
| --- | --- | --- |
| P1 | Exploitable vulnerability in production | Engage security incident response, deploy mitigations, rotate secrets |
| P2 | Reproducible crash in staging/nightly | File Sev 2 ticket, block releases, add regression test |
| P3 | Lint/sanitizer warnings with no repro | Log for next sprint, add sanitizer coverage |

## Playbook
1. Capture repro artifact (core dump, fuzz seed) and store in secure bucket.
2. Assign language SME + security partner.
3. Patch, backport, and update lifecycle calendar with remediation date.
