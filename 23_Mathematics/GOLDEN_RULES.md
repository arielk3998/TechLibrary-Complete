# Mathematics Golden Rules

1. **State assumptions first.** Every proof, derivation, or statistical claim must list its prerequisites, domains, and units before manipulating symbols.
2. **Preserve provenance.** Cite the exact text, edition, or DOI for every theorem/table you import and log it in `ResourceIndex.md`.
3. **Use reproducible arithmetic.** Prefer rational/symbolic manipulation; when floating-point is required, record precision, rounding mode, and error bounds.
4. **Track dimension and units.** Annotate matrices, tensors, and scalars with their shapes and physical units so reviewers can sanity-check operations.
5. **Separate experimentation from validation.** Never tune hyperparameters or select models on the same dataset used to claim statistical significance.
6. **Document approximations.** Whenever you linearize, truncate, or otherwise approximate, describe the order term and its practical impact.
7. **Version probability models.** Tie every probabilistic/forecasting model to a risk ledger entry with owner, data lineage, and review cadence.
8. **Cross-check with independent methods.** Aim for at least two proof techniques (e.g., direct + induction) or two numerical solvers before declaring victory.
9. **Keep AI copilots in the loop, not in charge.** All AI-generated derivations must pass the proof review template and manual verification.
10. **Retire stale references deliberately.** Move superseded material into `Archive/`, note the replacement, and update the manifest the same day.
