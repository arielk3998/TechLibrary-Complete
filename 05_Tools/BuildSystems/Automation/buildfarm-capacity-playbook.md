# Buildfarm Capacity Playbook

Scale build farms predictably while keeping cost under control.

## Inputs
- Target concurrency (builds/hour) and SLA (queue wait <5 min P95).
- Current worker pool utilization, CPU/RAM saturation, and storage IOPS.

## Capacity planning steps
1. **Model demand**
   - Forecast commits per hour and average build duration.
   - Include batch workloads (nightly releases, warm caches).
2. **Right-size worker pools**
   - Provide at least 25% headroom above peak concurrency.
   - Separate pools per architecture (linux-amd64, arm64, windows) to avoid noisy neighbors.
3. **Storage planning**
   - Keep cache storage at <70% utilization; scale object storage buckets with auto-tiering.
4. **Autoscaling policies**
   - Horizontal: scale Kubernetes/Docker workers based on queue depth or CPU.
   - Vertical: adjust machine types only during maintenance windows.
5. **Cost controls**
   - Use spot/preemptible nodes for non-critical builds with automatic retry to on-demand nodes.
   - Tag builds by repo/team for chargeback dashboards.

## Runbook triggers
| Symptom | Action |
| --- | --- |
| Queue wait >10 min P95 | Add 10% more workers immediately, investigate stuck jobs. |
| Worker saturation >85% CPU for 15 min | Expand pool or throttle concurrency flags. |
| Cache storage >80% | Kick off cleanup job; consider increasing retention tier. |

## Governance
- Capacity reviews every sprint with Build Eng + FinOps.
- Document scaling events and correlate with product launches.

## References
- Buildbarn / Buildfarm docs: https://github.com/buildbarn
- GitHub Actions self-hosted runners scaling: https://docs.github.com/en/actions/hosting-your-own-runners/about-self-hosted-runners
- Bazel Remote Execution API: https://github.com/bazelbuild/remote-apis
