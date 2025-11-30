# Numerical Stability Diagnostics Playbook

Run this checklist before trusting solver outputs, matrix factorizations, or simulation results.

## 1. Conditioning & scaling
- Compute condition numbers for critical matrices (1-, 2-, or ∞-norm) and log results.
- Scale inputs so magnitudes fall within 10–10 when possible; document scaling transforms.
- Detect near-singular systems using SVD or pivot growth metrics; fallback to regularization if needed.

## 2. Residual analysis
- Evaluate absolute and relative residuals (`||Ax - b||` vs. `||b||`) and define acceptance thresholds.
- Plot residual convergence for iterative methods; stop early if stagnation persists for >5 iterations.
- Cross-check solver outputs with high-precision arithmetic (e.g., `decimal` or `mpmath`) on sample problems.

## 3. Reproducibility
- Fix random seeds and solver parameters; capture them in experiment metadata.
- Re-run the computation on at least two hardware/OS combos or BLAS implementations when the blast radius is large.
- Preserve intermediate artifacts (LU factors, Jacobians, etc.) for postmortem analysis.

## 4. Sensitivity studies
- Perturb inputs with ±1e-6 relative noise to surface instability; measure output deltas.
- For PDE/ODE solvers, vary timestep/mesh resolution and confirm convergence order matches theory.
- Record any ad-hoc damping or smoothing you apply so reviewers understand trade-offs.

## 5. Documentation & escalation
- Summarize findings in the experiment log and link to `Guides/probabilistic-model-risk-ledger.md` if risk levels change.
- If diagnostics fail, block the release, open an incident, and update `_META/RESOURCE_MANIFEST.json` once the remediation lands.

Use this playbook with `AI_NOTES.md` whenever AI copilots suggest new numerical routines—never ship unverified math.
