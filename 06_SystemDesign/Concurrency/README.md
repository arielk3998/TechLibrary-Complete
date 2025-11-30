# Concurrency & Parallelism

This domain consolidates guidance for writing, testing, and operating concurrent software across runtimes (threads, async, actors, dataflow). Use it to select the right execution model, reason about memory ordering, and ship predictable systems under load.

## Scope
- Language-agnostic primitives: mutexes, semaphores, atomics, lock-free queues.
- Execution models: async/await schedulers, green threads, actors, CSP-style channels, GPU/accelerator kernels.
- Operational concerns: deadlock detection, backpressure, observability, chaos drills focused on scheduling faults.
- Tooling: profilers, race detectors (TSan, Thread Sanitizer, Go race detector), tracing for async spans.

## Folder overview
- `Threading/` – OS threads, memory models, synchronization strategies.
- `AsyncAwait/` – Structured concurrency, state machines, cancellation propagation.
- `ActorModel/` – Actor supervision, mailbox sizing, fault isolation.
- `Channels/` – CSP patterns, flow-control, message ordering.
- `Multiprocessing/` – Process pools, inter-process communication, shared memory.
- `Guides/` – Cross-cutting blueprints (observability, testing matrices, decision trees).

## Contribution checklist
1. Describe the failure mode you care about (deadlock, starvation, priority inversion) before suggesting fixes.
2. Reference the relevant standard or runtime documentation (e.g., C++ memory model, Go memory model, POSIX).
3. Include deterministic reproduction steps (minimal code or CLI) whenever highlighting bugs.
4. Explain how to measure success: latency budget, throughput target, race detector status, or test coverage gate.
5. Update `ResourceIndex.md` and `_META/RESOURCE_MANIFEST.json` when adding or retiring files.
