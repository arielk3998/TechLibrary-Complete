# Contract Testing Playbook

**Source of truth:** https://docs.pact.io/

## Why contract tests
- Catch breaking API changes earlier than end-to-end suites.
- Keep consumer and provider teams decoupled while sharing expectations.
- Provide fast feedback that can run on every pull request.

## Implementation checklist
1. Identify producer/consumer pairs and prioritize high-risk interactions.
2. Model each interaction as a contract (request + response, including headers/status/body).
3. Store contracts in version control with clear naming and semantic versioning.
4. Automate verification in CI: consumers publish contracts; providers verify before deploy.
5. Fail builds on incompatible changes; require coordination meeting notes for overrides.

## Good practices
- Keep payloads minimal to avoid fragile assertions.
- Use matching rules/wildcards for volatile fields.
- Automate pact-broker cleanup and add expiry reminders.
- Document escalation path when verification fails.
