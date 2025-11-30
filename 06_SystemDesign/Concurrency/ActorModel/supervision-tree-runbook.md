# Supervision Tree Runbook

## Design principles
- Model actors as a strict tree: supervisors own restart policies for their children and never share mutable state across branches.
- Keep actors single-responsibility (ingest, transform, persist) to minimize cascading failures.

## Restart policies
- **One-for-one:** restart only the failed child (default for lightweight workers).
- **One-for-all:** restart siblings when state coupling exists (e.g., sharded caches that must stay aligned).
- **Rest-for-one:** restart the failed child and younger siblings to preserve ordering guarantees.
Document the policy with rationale and acceptable downtime budgets.

## Monitoring
- Track mailbox depth, restart counts, and processing latency per actor.
- Emit alerts when restart frequency exceeds thresholds or when supervisor escalations propagate upward.

## Runbook steps
1. **Identify failing actor:** Use actor registry or tracing IDs to locate the supervisor path (e.g., `/root/ingest/parser`).
2. **Inspect cause:** Pull logs/core dumps for the actor; look for poison pills or serialization failures.
3. **Adjust policy:** If repeated restarts occur, consider escalating to parent or splitting work into additional actors.
4. **Post-incident:** Update acceptance tests and, if necessary, add circuit breakers or backpressure signals to upstream actors.

## Tooling references
- Akka supervision docs, Erlang/OTP `supervisor` behavior, Elixir `DynamicSupervisor` usage patterns.
