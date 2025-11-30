# Compiler Upgrade Runbook

## Scope
Use this runbook whenever bumping compilers/interpreters (GCC/Clang, Go toolchain, Rust, .NET SDK). It standardizes regression detection and rollout controls.

## Preconditions
- Lifecycle calendar shows target version with green readiness.
- Integration tests exist for every supported architecture (x86_64, arm64, Windows, Linux, macOS).
- Docker/VM images for the new toolchain published to internal registry.

## Steps
1. **Sandbox validation**
   - Run upstream release notes through `ai-lint` to flag breaking flags.
   - Build representative OSS repos (llvm-test-suite, go test all std) for smoke verification.
2. **Compatibility scan**
   - Execute `compiler-delta-report.ps1 -Baseline vX -Candidate vY` to diff warnings/errors.
   - Update suppression lists and track new diagnostics in Jira.
3. **Perf + size regression**
   - Capture benchmark deltas with `hyperfine` and `size` per target binary.
   - Fail upgrade if P95 regression >2% without waiver.
4. **Rollout**
   - Enable via feature flag in CI to 10% of repos, expand daily while watching error budget.
   - Announce final migration plus fallback instructions.

## Exit criteria
- All CI agents using new compiler.
- Backward-compatible container images tagged and referenced in docs.
- Incident review completed if any blocking issue surfaced.
