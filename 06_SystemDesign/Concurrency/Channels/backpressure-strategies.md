# Channel Backpressure Strategies

## Choose a channel type
- **Bounded buffered channel:** Most predictable; set size based on consumer latency budget.
- **Unbounded channel:** Only acceptable for low-QPS control signals; instrument carefully.
- **SPSC/MPSC specialized queues:** Use when concurrency characteristics are known (e.g., Disruptor, ring buffers).

## Techniques
- **Credit-based flow control:** Producers must hold tokens; replenish when consumers ack.
- **Windowing:** Allow N in-flight messages; shrink window when downstream slows.
- **Leaky bucket / token bucket:** Rate-limit producers before enqueuing.
- **Load shedding:** Drop oldest or lowest-priority items when buffer crosses thresholds.

## Instrumentation
- Expose channel depth, enqueue rate, dequeue rate, and drop counters.
- Attach tracing spans with causal links between producer and consumer to debug head-of-line blocking.

## Testing
- Simulate slow consumers (sleep, CPU pin) and verify producers receive backpressure signals.
- Run fuzz tests that randomly close channels mid-flight to ensure producers exit gracefully.

## References
- Go channel blocking semantics, Kotlin Flow backpressure, Reactive Streams spec, Akka streams demand signals.
