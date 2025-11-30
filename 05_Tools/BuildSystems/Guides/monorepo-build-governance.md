# Monorepo Build Governance Guide

Monorepos amplify build impact—every pipeline change affects thousands of engineers. Use this guide to define ownership and guardrails.

## Principles
- **Single source of truth.** One Bazel/Turborepo/Gradle root config per repo; no per-team forks.
- **Owner matrix.** Assign DRI teams for toolchain upgrades, remote-exec clusters, and shared macros.
- **Policy-driven change control.** Require RFCs for:
  - Introducing a new rule/macro that touches >5% of targets.
  - Tweaking remote cache TTL, concurrency ceilings, or critical flags like `--experimental_action_cache_store_output_metadata`.
  - Changing default toolchain versions.

## Governance Workflow
1. **Proposal intake.** Capture motivation, risk, rollout plan, and backout steps. Link capacity data and historical failure rates.
2. **Dry-run queue.** All build graph changes run as shadow builds on at least 5% of targets before merging.
3. **Artifacts + provenance.** Ensure SLSA L3 attestations accompany each promoted build or toolchain image.
4. **Post-change review.** Within 72 hours, review buildfarm metrics (queue depth, cache hit %, critical path duration) and compare to baselines.

## Escalations
- Severity 1: >30% of builds failing or waiting >30 minutes—page Build Engineering on-call, freeze merges, drain remote workers.
- Severity 2: Cache hit rate drops below 70% for 15+ minutes—notify on-call, enable deeper tracing, pause rollouts.

## References
- Google Bazel Monorepo Playbook: https://bazel.build/rules
- Meta Build Healthguard (public talk): https://engineering.fb.com/2021/09/27/open-source/build-systems-at-scale/
