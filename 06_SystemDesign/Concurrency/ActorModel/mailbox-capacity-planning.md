# Mailbox Capacity Planning

## Inputs
- Peak message ingress rate (msgs/sec) with percentile tail.
- Average processing latency per message.
- Acceptable queueing delay before SLA violation.

## Sizing formula
1. Compute Little's Law baseline: `capacity ≈ arrival_rate * processing_latency`.
2. Add burst buffer (typically 3×) to absorb GC pauses and deployment jitters.
3. Enforce maximum mailbox size to prevent unbounded memory usage; define overflow policy (drop oldest, reject, offload).

## Strategies
- **Dedicated dispatcher:** Assign CPU-bound actors to their own dispatcher thread pools to avoid starvation.
- **Priority mailboxes:** For latency-sensitive control messages, use priority queues or separate mailboxes.
- **Backpressure:** Signal upstream producers (HTTP 429, gRPC status, reactive streams request) when occupancy crosses 70%.

## Observability
- Export mailbox depth histograms and per-actor service time metrics.
- Alert when depth stays above 80% of capacity for >1 minute or when drops occur.

## Validation
- Run soak tests with synthetic traffic spikes and GC pressure.
- Disable network connectivity to simulate downstream stalls; verify overflow policy behaves as expected.
