# Data Quality SOP

**Source of truth:** https://developers.google.com/machine-learning/guides/good-data

## Principles
- Garbage in equals garbage out: prioritize data audits before model tweaks.
- Version everything (raw dumps, feature tables, labels) with immutable storage.
- Automate validation so regressions are caught before training kicks off.

## Checks
- **Schema drift:** Column adds/drops, type mismatches, nullability.
- **Statistical drift:** Mean/variance shifts, correlation changes, missing value rate.
- **Label integrity:** Class balance, leakage detection, agreement among raters.
- **Bias indicators:** Demographic parity, equal opportunity, per-group metrics.

## Workflow
1. Define expectations with tools like Great Expectations or TensorFlow Data Validation.
2. Run validation inside the data pipeline and fail fast on critical errors.
3. Publish daily data-quality reports with green/yellow/red status.
4. Block training jobs when data freshness or quality SLAs are missed.
