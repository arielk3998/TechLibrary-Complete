# Structured Concurrency Cookbook

## Goals
Guarantee that spawned tasks complete within lexical scopes, cancellations propagate predictably, and resource cleanup happens exactly once.

## Patterns
- **Task scopes:** Use `asyncio.TaskGroup`, Kotlin `coroutineScope`, Swift `async let`, or C++ executors to tie child lifetimes to a parent.
- **Fan-out/fan-in:** Launch tasks inside the scope and collect results via `gather`/`join`. Enforce concurrency limits (semaphores) to avoid flooding.
- **Timeout wrappers:** Wrap scopes with unified cancellation (`asyncio.timeout`, Kotlin `withTimeout`) and convert timeouts into domain errors.

## Error handling
- Fail-fast scopes log structured context (operation name, correlation IDs) before bubbling exceptions.
- Provide recovery hooks for partial successes (e.g., retry idempotent subtasks while cancelling others).

## Instrumentation
- Attach tracing spans around scopes with child relationships to visualize concurrency trees.
- Record metrics: max concurrent tasks, average runtime, cancellation rate, and backlog age.

## Anti-patterns
- Floating tasks started via `create_task` and never awaited.
- Blocking calls (disk/network) inside event loops; push those to dedicated executors/thread pools.
- Swallowing cancellations by catching `CancelledError` / `CancellationException` without rethrowing after cleanup.
