# Concurrency Observability Matrix

| Signal | Threads/Locks | Async/Await | Actors | Channels | Multiprocessing |
| --- | --- | --- | --- | --- | --- |
| Metrics | Lock hold time, contention %, context switches | Task queue depth, event loop lag | Mailbox depth, restart count | Enqueue/dequeue rate, drops | Queue latency, worker CPU/RSS |
| Tracing | Span links with thread id & lock name | Async span propagation, await frames | Actor path + message ids | Producer→consumer causal spans | Task id, worker pid |
| Logging | Structured lock acquisition/release pairs | Await/resume markers, cancellation logs | Supervisor escalation logs | Backpressure warnings | Worker lifecycle, IPC errors |
| Profiling | `perf`, ETW, `thread apply all bt` | Flamegraphs that stitch async frames | Scheduler profiling (Akka, Erlang) | Queue sampling, scheduler stats | CPU affinity, cache misses |

## Usage instructions
1. Pick the execution model driving the incident.
2. Ensure every row for that column has at least one instrumentation mechanism implemented.
3. Record gaps in your backlog if a signal is missing; lack of observability is itself a Sev-2 defect.

## Tooling references
- OpenTelemetry semantic conventions for spans and metrics.
- Concurrency Visualizer (Windows), `perf sched` (Linux), `tokio-console` (Rust async).
