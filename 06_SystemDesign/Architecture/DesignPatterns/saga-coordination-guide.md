# Saga Coordination Guide

## Choose choreography vs. orchestration
- **Choreography** when services already emit domain events and coupling must stay low.
- **Orchestration** when workflows need centralized visibility, compensation ordering, or human-in-the-loop steps.

## Design steps
1. Model each step's action, compensating action, and timeout budget.
2. Define idempotency keys per step; store saga state in durable storage with correlation IDs.
3. Decide retry/backoff policy and max attempts; fallback to human review beyond limit.

## Failure handling
- Emit metrics/logs for saga state transitions (Pending, Completed, Compensating, Failed).
- Provide manual intervention console for replays or forced completion.

## Tooling
- Use workflow engines (Temporal, Cadence, Camunda) for orchestration; for choreography, implement event router with schema registry.
- Version sagas carefully—run old and new orchestrations in parallel until all inflight instances drain.

## Testing
- Simulate downstream failures and network partitions; ensure compensations run exactly once.
- Include contract tests for all steps to guarantee compatibility.
