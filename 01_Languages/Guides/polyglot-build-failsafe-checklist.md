# Polyglot Build Fail-Safe Checklist

Prevent a single language upgrade from breaking multi-language monorepos.

## Controls
- Enforce hermetic builds: each language pulls toolchains from pinned OCI images.
- Run `bazel cquery`/`nx graph` to confirm dependency graph unchanged before merging.
- Cache busting rules documented per language so stale artifacts do not cause heisenbugs.

## Validation steps
1. Execute smoke tests for every language tier (unit + integration) before merging.
2. Compare binary/interface hashes to prior release; alert if delta exceeds threshold.
3. Keep rollback plan (git tag + toolchain artifact) ready for fast revert.

## Disaster recovery
- If CI outage occurs, triage by disabling lowest tier languages first.
- Use feature flags to decouple runtime rollouts from compiler updates.
