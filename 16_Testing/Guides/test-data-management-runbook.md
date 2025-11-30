# Test Data Management Runbook

**Source of truth:** https://learn.microsoft.com/en-us/azure/architecture/data-guide/testing/test-data-management

## Objectives
- Guarantee deterministic, privacy-safe datasets for automated suites.
- Keep refresh cycles predictable across environments (dev, QA, staging).

## Workflow
1. **Classify data.** Separate synthetic, anonymized, and production-like subsets.
2. **Provision pipelines.** Use IaC to seed databases/files before tests run.
3. **Mask & subset.** Apply irreversible masking and include referential-integrity checks.
4. **Refresh cadence.** Schedule nightly builds plus ad-hoc refresh triggers.
5. **Audit.** Log who requested datasets and why; enforce retention SLAs.

## KPIs
- Time to refresh staging data < 30 minutes.
- % of suites blocked by data drift (target < 2%).
- Masking coverage across PII columns (target 100%).
