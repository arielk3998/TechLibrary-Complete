# OWASP Proactive Controls — Field Notes

Summary of the 10 proactive controls for developers:
1. **Define Security Requirements** – capture NFRs, threat models, compliance constraints before coding.
2. **Leverage Security Frameworks and Libraries** – prefer vetted frameworks with secure defaults (e.g., Spring Security, ASP.NET Identity).
3. **Secure Database Access** – parameterized queries, least-privilege accounts, centralized secrets.
4. **Encode and Escape Data** – context-specific output encoding for HTML, CSS, JS, URL, and SQL.
5. **Validate All Inputs** – positive validation, canonicalization, reject known bad patterns, enforce strict schemas.
6. **Implement Digital Identity** – strong authentication flows, MFA, secure session management, replay defense.
7. **Enforce Access Controls** – deny-by-default, policy-as-code, segregation of duties.
8. **Protect Data Everywhere** – encryption at rest/in transit, key rotation, secure storage of backups.
9. **Implement Security Logging and Monitoring** – tamper-resistant logs, alerting tied to runbooks.
10. **Handle All Errors and Exceptions** – user-friendly messages, no stack traces or secrets, centralized exception handling.

Use this note with `09_Security/OWASP/owasp-top-ten.html` and ASVS to craft secure SDLC checklists.
