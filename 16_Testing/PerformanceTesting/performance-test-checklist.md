# Performance Test Checklist

**Source of truth:** https://grafana.com/docs/k6/latest/testing-guides/load-testing-checklist/

## Prep
- Define SLIs/SLOs (latency, throughput, error budgets).
- Capture representative scenarios + arrival rates.
- Size infrastructure and data sets to mirror production ratios.

## Execution
- Warm up systems; discard first N minutes of metrics.
- Tag traffic (e.g., `x-loadtest: true`) for observability filtering.
- Monitor saturation signals: CPU, GC, DB locks, queue depth.
- Capture client + server timestamps to diagnose network vs code bottlenecks.

## Analysis
- Compare 50/90/99th percentiles to SLOs.
- Track resource cost per request; highlight scaling regression.
- Feed findings into capacity model and CI regression thresholds.
