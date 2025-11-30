# Workflow Golden Rules

1. **Single source of truth.** Every change request has one canonical ticket that links to design docs, code, tests, and approvals.
2. **Risk-driven approvals.** Do not escalate everything to CABs; follow the risk matrix and document rationale for overrides.
3. **No dark deployments.** Before enabling features, confirm observability, alerting, and rollback instructions are published.
4. **Humans stay in loop for AI.** AI copilots may draft artifacts but cannot approve, merge, or close tickets.
5. **Incident learnings feed backlog.** Action items must have owners, due dates, and verification; close only when evidence exists.
6. **Telemetry or it didn’t happen.** Every workflow stage emits metrics (lead time, WIP, change fail rate) that roll into the operations dashboard.
7. **Timebox decision stalls.** Escalate after 2 business days if blockers are not resolved; status must be visible to stakeholders.
