# AI Usage Notes – Concurrency

## Prompting guidelines
- Include the target runtime (Go goroutines, Rust async, Java Loom) and workload characteristics (IO-bound, CPU-bound) so the assistant can pick the right primitives.
- Provide sample contention metrics or traces when asking for tuning advice; otherwise the model cannot reason about lock hotspots.
- When requesting code, specify thread-safety requirements (“must be wait-free”, “only single-producer multi-consumer”) to avoid vague responses.

## Validation steps
- Compile and run generated code with sanitizers: `-fsanitize=thread` for Clang/GCC, `go test -race`, `cargo miri`, or `loom` models for Rust.
- Add deterministic tests (seeded schedulers, virtual time) before accepting AI-authored concurrency utilities.
- Diff AI suggestions against `GOLDEN_RULES.md`; reject if they introduce unbounded goroutines, blocking calls on async executors, or unsignaled condition variables.

## Data handling
- Never share proprietary traces or production minidumps; scrub thread names and redact identifiers before posting to external models.
- Replace real message payloads with shape-only examples (field names, approximate sizes) to avoid leaking user data.

## Incident response
- If AI-authored changes trigger deadlocks or race regressions, capture the prompt/response pair, roll back immediately, and add a post-incident note in this folder describing the failure signature so future prompts are scoped better.
