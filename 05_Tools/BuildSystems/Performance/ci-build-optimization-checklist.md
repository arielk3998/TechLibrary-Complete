# CI Build Optimization Checklist

Use this checklist before merging any CI pipeline change that impacts build latency or cost.

## Inputs
- Baseline metrics: queue wait, critical path duration, cache hit %, max RSS per worker.
- Proposed change summary and target repositories/pipelines.

## Checklist
1. **Dependency graph hygiene**
   - Remove unused deps; enforce strict deps for Bazel/Gradle (`--strict_java_deps=error`, `checkDeps` plugin).
2. **Parallelism review**
   - Cap CPU usage at 80% per worker; prefer more workers over oversubscribing threads.
   - Use platform-specific flags: Bazel `--jobs`, Gradle `org.gradle.workers.max`, pnpm `--workspace-concurrency`.
3. **Cache friendliness**
   - Ensure action keys exclude timestamps/temp paths.
   - Sync `.bazelrc`/`gradle.properties` changes across runners before rollout.
4. **I/O footprint**
   - Enable remote execution for large link steps; compress intermediate artifacts.
   - Mount ephemeral SSD volumes for Git clones and object stores.
5. **Observability hooks**
   - Emit traces (`--experimental_profile_cpu`, Gradle Build Scan) and send to the build telemetry dataset.
6. **Canary rollout**
   - Shadow builds on 10% traffic for 24 hours with auto-rollback if latency increases >5%.

## Sign-off
- Build Engineering lead approves concurrency/cache changes.
- Security reviews any modifications to signing/SBOM steps.
- SRE verifies observability hooks before general availability.
