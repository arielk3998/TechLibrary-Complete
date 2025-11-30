# CI Test Automation Guide

**Source of truth:** https://docs.github.com/en/actions/automating-builds-and-tests/about-continuous-integration

## Pipeline design
- Break suites by scope (lint, unit, contract, integration, e2e) with independent jobs.
- Fail fast via required checks; archive artifacts/logs for 30 days.
- Cache dependencies but invalidate on lockfile changes.

## Test hygiene
- Seed deterministic data and avoid cross-job coupling.
- Parallelize shards with clear ownership of retry logic.
- Enforce flaky-test quarantine + burn-down backlog.

## Governance
- Require code owners on workflow files.
- Emit metrics (duration, queue time, pass rate) to observability stack.
- Document rollback/disable procedures for each suite.
