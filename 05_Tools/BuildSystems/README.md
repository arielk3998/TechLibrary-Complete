# Build Systems Domain

The Build Systems domain collects references, runbooks, and governance guardrails for the compilers, dependency managers, and orchestration tooling that turn source code into deployable artifacts. Use this space when you need to:

- Compare capabilities across Bazel, CMake, Gradle, Cargo, pnpm, Webpack/Vite, and other build frontends.
- Stand up hermetic build farms with remote caching, artifact signing, and reproducibility guarantees.
- Tune CI build performance, track pipeline SLIs/SLOs, and scale out build-farm capacity.
- Enforce software supply-chain controls such as SBOM generation, provenance attestations, and tamper-resistant release gates.

## Folder map
- `Guides/` — Strategy docs and capability matrices for selecting and governing build tools.
- `Operations/` — Runbooks for hermetic builds, cache management, and day-2 operations.
- `Performance/` — Checklists and dashboards for optimizing build throughput and failure triage.
- `Security/` — Supply-chain hardening, SBOM governance, and signing requirements.
- `Migration/` — Step-by-step playbooks for toolchain transitions (Gradle→Bazel, npm→pnpm, etc.).
- `Observability/` — Instrumentation patterns plus investigation templates for flaky or failing builds.
- `Automation/` — Capacity management and automation patterns for build farms and shared runners.
- `Cargo/`, `CMake/`, `NPM_Yarn/`, `Pip_Poetry/`, `Webpack_Vite/` — Mirrors of upstream tool documentation for offline use.

## Contribution expectations
1. Explain why the artifact matters (e.g., reduces cache misses by X%, unblocks remote execution) before diving into steps.
2. Link every control, checklist item, or workflow to the upstream spec or vendor guidance it is derived from.
3. Keep examples language-agnostic unless the file explicitly targets a single ecosystem; provide equivalent flags for at least two major toolchains when possible.
4. Call out prerequisites (runtimes, disk footprint, credential scope) so build engineers can apply runbooks safely in production queues.
5. Update `ResourceIndex.md` whenever a new guide lands or an old one is archived. Mention the owning team/role when relevant so escalations are unambiguous.
