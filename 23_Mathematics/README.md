# Mathematics Domain

The Mathematics domain captures the proofs, references, and governance needed to keep quantitative work (algorithms, ML, finance, physics) correct and auditable. Pair these resources with domain notebooks and AI copilots whenever you need:

- Ground-truth theory (linear algebra, probability, statistics, numerical analysis) before coding.
- Validation kits for models, experiments, and research-grade metrics.
- Intake and review processes for proofs, derivations, and math-heavy specs.

## Folder map
- `DiscreteMath/` — Combinatorics, logic, and finite structures references.
- `GraphTheory/` — Graph-theory primers aligned to algorithm playbooks.
- `LinearAlgebra/` — Matrix analysis, spectral methods, and course mirrors.
- `Numerical/` & `NumericalMethods/` — Floating-point guidance, iterative methods, stability references.
- `Probability/` & `Statistics/` — Distribution tables, cheat sheets, and inferential methodology.
- `Guides/` — Governance kits for proof review, statistical validation, and refresh cadences.
- `Archive/` — Retired texts plus successors (see `ArchiveIndex.md`).

## Governance package
- **Proof + derivation review:** `Guides/math-proof-review-template.md` standardizes objectives, assumptions, and reviewer sign-off.
- **Statistical evidence quality:** `Guides/statistical-validation-slice-matrix.md` defines the hypothesis, calibration, drift, and fairness slices to run before publishing.
- **Numerical stability:** `Guides/numerical-stability-diagnostics-playbook.md` documents conditioning tests, residual thresholds, and reproducibility rules.
- **Risk tracking:** `Guides/probabilistic-model-risk-ledger.md` ties each probabilistic model to owners, data lineage, and alerting hooks.
- **Freshness + provenance:** `Guides/mathematics-reference-refresh-sop.md` outlines how/when to mirror upstream textbooks, PDFs, and datasets.

## Operating cadence
1. Re-run the statistical slice matrix for every model release or methodology update; store evidence beside experiment notebooks.
2. Refresh mirrored references quarterly (≤90 days) unless upstream cadence dictates faster; record status in `_META/RESOURCE_MANIFEST.json` and `_META/UPDATE_LOG.md`.
3. Attach signed proof-review templates to all major architecture docs that contain mathematical derivations.
4. Keep AI copilots aligned with `AI_NOTES.md` before prompting them with theorem/proof work.

## Contribution expectations
- Provide context blocks at the top of each markdown/PDF (source, edition/date, license) so auditors can trace provenance.
- Whenever you add a new formula sheet or derivation, include a short "where this applies" summary plus validation snippet.
- Maintain parity between this README, `ResourceIndex.md`, and the manifest—no orphaned files.
- Log every retirement in `ArchiveIndex.md` with the reason and replacement material.
- Prefer vendor-neutral math references; when you must rely on proprietary material, document access restrictions and mirror policies.

## Backlog watchlist
- Expand discrete math coverage with decision diagram and SAT formulations.
- Add stochastic calculus primers under Probability for quant/finance workloads.
- Build a smoke-test harness that can symbolically differentiate notebooks and flag inconsistent units.
