# Thread-Safety Playbook

Use this playbook to classify state and choose synchronization primitives intentionally.

## Inventory shared state
1. List every mutable structure and annotate whether it is single-writer, multi-writer, or append-only.
2. Specify the required consistency level (atomic, eventual, idempotent) and acceptable staleness per field.

## Primitive selection
- **Single-writer, many readers:** prefer reader-writer locks or epoch-based reclamation; document upgrade paths.
- **Contention-sensitive hot paths:** evaluate lock-free queues or sharded mutexes to keep critical sections < 5 µs.
- **Cross-platform portability:** stick to C++ `std::mutex` + `std::atomic` or Rust `parking_lot` to avoid undefined scheduling assumptions.

## Coding standards
- Wrap synchronization in RAII helpers (`std::scoped_lock`, `std::unique_lock`) and forbid raw `lock()` / `unlock()` pairs.
- Annotate each atomic with memory order semantics; default to `memory_order_seq_cst` until you document a weaker requirement.
- Keep critical sections observable via tracing spans so profiling quickly surfaces contention.

## Verification
- Run ThreadSanitizer/Helgrind weekly and fail CI when new races appear.
- Capture `perf` or ETW samples to ensure lock hold times stay within SLO.
- Document recovery plans if a mutex becomes poisoned (Rust) or threads panic unexpectedly.
