# Mathematics AI Usage Notes

AI copilots are helpful for summarizing proofs, generating symbolic manipulations, and drafting experiment outlines—but only when guardrails stay tight.

## Prompting guardrails
- Inject the problem class (e.g., "finite field polynomial factorization") and any constraints (fields, tolerances, acceptable approximations) into the system prompt.
- Provide canonical references plus the relevant sections so the model grounds its answer (e.g., "Use Strang 2016, Chapter 5").
- Ban the model from inventing constants or theorems—require explicit citations and highlight unknown steps for manual follow-up.
- For numeric tasks, specify required precision, conditioning checks, and acceptable solvers ahead of time.

## Validation expectations
- Run every AI-produced proof through `Guides/math-proof-review-template.md` and capture reviewer sign-off before merging.
- When AI suggests statistical conclusions, replay the analysis using the slices from `Guides/statistical-validation-slice-matrix.md`.
- Any AI-crafted numerical method must execute the diagnostic loop in `Guides/numerical-stability-diagnostics-playbook.md` (condition numbers, residuals, reproducibility seeds).
- Store prompt/response pairs when they influence published math; redact sensitive data but keep context for audits.

## Data handling
- Never paste proprietary datasets or exam content into third-party LLMs—use sanitized subsets or local models.
- Keep probability distributions, sufficient statistics, and random seeds in encrypted storage with access logging.
- Tag all notebooks with the exact resource versions they cite so future reruns can align references.

## Incident response
- If an AI-derived proof or model is later found incorrect, capture the faulty prompt, link the affected artifact, and create an incident referencing `Guides/probabilistic-model-risk-ledger.md`.
- Notify stakeholders when statistical claims need retraction; archive the flawed material and point to replacements in `ArchiveIndex.md`.
- Re-run the impacted slices/diagnostics after fixes, then update `_META/RESOURCE_MANIFEST.json` timestamps to prove remediation.
