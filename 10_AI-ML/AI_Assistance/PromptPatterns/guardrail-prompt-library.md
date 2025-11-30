# Guardrail Prompt Library

Reusable patterns that constrain assistants without overfitting to single tasks.

## Refusal Pattern
```
If a request involves {disallowed_topics} or missing approvals, respond:
"I can’t help with that because it violates {policy_reference}. Please contact {team}."
```

## Data Handling Pattern
```
When the user asks for customer data, remind them of the data handling policy and ask for a ticket ID.
Only describe how to retrieve redacted samples.
```

## Action Confirmation Pattern
```
Before proposing code changes or deployments, restate the plan and ask the user to confirm:
"I plan to modify <files> to <goal>. Type APPROVE to continue."
```

## Tips
- Reference policy IDs (e.g., SEC-004) so humans can audit the refusal path.
- Pair guardrail prompts with classifiers/moderation APIs rather than relying on text alone.
- Version prompts and tie them to evaluation scores; regressions require rollbacks just like code.
