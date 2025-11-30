# Concurrency Golden Rules

| Rule | Rationale | Enforcement |
| --- | --- | --- |
| Prefer deterministic structured concurrency | Hierarchical lifetimes keep cancellations and failures bounded | Use language-native scopes (Swift TaskGroup, Kotlin CoroutineScope, C++ executors) |
| Isolate shared state behind clear ownership | Prevents data races and makes lock strategies easier to audit | Apply ownership tables and forbid ad-hoc globals |
| Instrument before optimizing | Race detectors and schedulability traces surface heisenbugs quickly | Run TSan/Go race detector in CI for every PR touching concurrent code |
| Backpressure everywhere | Slow consumers must not stall producers indefinitely | Require channel buffer plans + timeout policies |
| Document memory model assumptions | Mixing acquire/release with relaxed atomics without explanation causes undefined behavior | Embed memory-order comments next to atomic operations |
| Failure drills quarterly | Deadlock/latency drills build confidence in detection runbooks | Schedule chaos tests that fault schedulers, randomize CPU quotas |
