# Security Testing SDLC Checklist

**Source of truth:** https://owasp.org/www-project-web-security-testing-guide/latest/

## Activities by phase
- **Design:** Threat modeling, abuse-case reviews, security requirements traceability.
- **Implementation:** Secure code review, dependency scanning, secrets detection.
- **Verification:** Dynamic testing (WSTG), API fuzzing, authZ/access control tests.
- **Release/Operate:** Pen tests, bug bounty intake, regression of critical vulns.

## Execution notes
- Map tests to OWASP Top 10 + company policies.
- Automate baseline WSTG checks in CI, escalate high/critical immediately.
- Track MTTR for vulnerabilities and require post-fix regression cases.
