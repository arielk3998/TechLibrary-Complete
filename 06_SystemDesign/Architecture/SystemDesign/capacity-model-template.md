# Capacity Model Template

## Inputs
- Traffic forecasts: requests/sec per use case, seasonal peaks, marketing events.
- Workload profile: CPU cost, memory footprint, IO per request, external dependencies.
- SLO/SLA targets (latency, availability) and redundancy requirements.

## Sheet structure
1. **Demand tab** – baseline, p95, p99 traffic projections.
2. **Resource tab** – instance types, autoscaling rules, headroom assumptions.
3. **Cost tab** – infra spend per environment, licensing costs, margin targets.
4. **What-if tab** – failure scenarios (region loss, dependency outage) and scaling response.

## Process
- Update quarterly or after major launches; require product/finance sign-off.
- Store calculations (Excel/Sheets) alongside CSV exports for automation.

## Validation
- Run load tests to confirm model assumptions; capture results next to the model.
- Compare predicted vs. actual utilization monthly; adjust factors if variance >10%.

## References
- AWS Well-Architected cost optimization, Google SRE capacity planning chapter.
