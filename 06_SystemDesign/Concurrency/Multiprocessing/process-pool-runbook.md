# Process Pool Runbook

## When to choose multiprocessing
- CPU-bound workloads that cannot release the GIL (Python) or saturate vector units.
- Memory isolation requirements (sandboxing untrusted tasks).

## Architecture
- Use a master scheduler dispatching tasks via IPC (queues, shared memory ring buffers, gRPC).
- Keep worker initialization idempotent: preload models, pin CPU affinity, warm caches.
- Track resource limits per worker (RLIMIT_AS, RLIMIT_NOFILE, cgroups) to avoid noisy neighbor effects.

## Lifecycle management
- Implement heartbeat pings; recycle workers exceeding max task count or memory growth thresholds.
- Graceful shutdown: stop accepting new work, drain queues, send termination signals with timeout fallback (SIGTERM → SIGKILL).

## Observability
- Export per-worker CPU, RSS, queue length, and task latency metrics.
- Collect core dumps on crash and store with task metadata for debugging.

## Troubleshooting checklist
- Hung worker: inspect IPC queue depth, strace the process, gather GDB backtraces.
- Slow throughput: profile serialization overhead or increase batch sizes.
- Memory leak: run jemalloc/malloc stats or use tracemalloc to fingerprint allocations.
