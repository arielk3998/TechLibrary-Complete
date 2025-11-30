# Build Systems Golden Rules

1. **Treat builds as production workloads.** Apply the same SLOs, monitoring, and incident processes you use for customer traffic—failed builds are outages for developers.
2. **Pin everything.** Toolchains, container images, dependency manifests, and compiler flags must be versioned and reproducible; document the pin inside the repo and in the buildfarm image.
3. **Prefer hermetic execution with isolated credentials.** Builds run with the minimum token scope and never rely on developer-specific state.
4. **Cache safely or not at all.** Remote caches require integrity verification (SHA256 + attestation) and eviction policies; never mix trusted and untrusted artifacts.
5. **Gate releases on provenance.** SBOM generation, provenance attestations (SLSA/Sigstore), and policy checks are required before artifacts leave the build boundary.
6. **Shift-left build performance reviews.** Add profiling to every major CI change and prove that concurrency/storage budgets can handle the delta.
7. **Document escape hatches.** When an emergency bypass exists (manual build, cache flush, etc.) include rollback steps and expiration criteria.
8. **Automate dependency onboarding.** New languages or package managers must ship with bootstrapping scripts, validation tests, and rollback stories before developers adopt them.
