# Architecture Golden Rules

| Rule | Rationale | Enforcement |
| --- | --- | --- |
| Map every service to a bounded context | Prevents overlapping ownership and data coupling | Architecture review checklist + context map diagrams |
| Version contracts explicitly | Breaking API changes must be communicated and reversible | Publish OpenAPI/gRPC schemas with lifecycle states |
| Design for failure budgets, not perfection | Enforces realistic SLOs and capacity plans | SLO templates + error budget policies |
| Keep synchronous call chains short | Reduces cascading latency and blast radius | Limit to ≤3 hops for user request paths |
| Prefer idempotent, replay-safe workflows | Enables retries, sagas, and recovery after incidents | ADR gate: prove operations are idempotent or provide compensations |
| Document decisions as ADRs within 48h | Maintains tribal knowledge and context for AI agents | CI check for ADR references per major change |
