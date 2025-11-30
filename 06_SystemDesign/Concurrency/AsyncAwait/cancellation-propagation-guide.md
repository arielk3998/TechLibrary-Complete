# Cancellation Propagation Guide

## Principles
- Cancellations should flow top-down from initiating requests, ensuring no orphaned work lives past its usefulness.
- Downstream tasks must differentiate between cooperative cancellation and genuine failures (timeouts vs. exceptions).

## Implementation recipes
- **Python:** Wrap async operations with `asyncio.timeout()` and let `CancelledError` bubble; ensure `finally` cleanups await child tasks before returning.
- **Kotlin/Java:** Use `withContext` on structured scopes, always check `isActive`, and convert blocking calls via `suspendCancellableCoroutine`.
- **Rust:** Propagate `CancellationToken` handles into spawned tasks and call `token.cancel()` when parents exit.

## Resource cleanup
- For streaming responses, close channels/queues with sentinel values so consumers exit gracefully.
- When cancellation occurs mid-transaction, roll back optimistic writes and emit compensating events if necessary.

## Testing
- Build unit tests that cancel tasks at multiple checkpoints (before IO, mid-loop, during aggregation).
- Use virtual time (TestScheduler) to simulate cancellations deterministically.
- Inject cancellation faults in CI (randomized cancels) to prove idempotent cleanup.

## Observability
- Emit structured logs when tasks observe cancellations (task id, parent id, duration, cleanup status).
- Track cancellation metrics per service to identify systemic slowness vs. normal behavior.
