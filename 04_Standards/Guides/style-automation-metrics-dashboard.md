# Style Automation Metrics Dashboard

## KPIs
- Lint violations per KLOC (goal: trending downward quarter over quarter).
- Number of blocked merges due to standards failures.
- Time to remediate style regressions after detection.
- Coverage of auto-fixers vs. manual fixes.

## Data sources
- CI artifacts from lint workflows.
- Code review tooling (labels, comments).
- Incident tracker for standards-related outages.

## Implementation notes
- Export metrics to the central telemetry warehouse via `_Tools/automation/export-standards-metrics.ps1`.
- Visualize in Power BI / Grafana with slices per language and repository tier.
