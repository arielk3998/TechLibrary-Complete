# Build Metrics Dashboard Specification

Define the core signals every build team must monitor. Implement the dashboard in Grafana/Looker using the metrics below.

## Required panels
1. **Queue depth & wait time**
   - Metric: `build_queue_depth`, `build_wait_seconds`.
   - Thresholds: warn at 50 jobs queued or >5 min wait; page at 150 jobs or >15 min.
2. **Critical path duration**
   - Metric: `build_critical_path_seconds` (per pipeline).
   - Display P50/P95 trends split by branch.
3. **Cache hit ratio**
   - Metric: `remote_cache_hit_ratio`, `remote_exec_success_ratio`.
   - Annotate config pushes or cache purges.
4. **Failure taxonomy**
   - Metrics grouped by label: infra, flaky test, dependency, toolchain, capacity.
   - Feed from build metadata or Bazel/Gradle build events.
5. **Resource consumption**
   - CPU %, RAM, disk throughput per worker pool.
   - Highlight saturation >80% sustained for 10 minutes.
6. **Security gates**
   - Count of builds missing SBOM/provenance/signing.

## Implementation tips
- Export Bazel BEP to Pub/Sub -> Dataflow -> BigQuery -> Looker.
- For Gradle, enable Build Scan export API and forward to Kafka.
- Normalize job IDs so multi-stage CI (GitHub Actions, Buildkite) can be correlated.

## Operational runbook
- Dashboard owner rotates quarterly.
- Update alert thresholds whenever repo size or build farm capacity changes >15%.
- Keep historical data (BigQuery partitioned tables) for at least 180 days for trend analysis.
