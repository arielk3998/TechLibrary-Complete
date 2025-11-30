# Math Proof Review Template

Use this template whenever a proof, derivation, or symbolic transformation ships with TechLibrary artifacts.

## 1. Metadata
- **Title / Reference:**
- **Author(s):**
- **Source / Edition / DOI:**
- **Linked Asset:** (README section, notebook, spec, etc.)
- **Review Date:**
- **Reviewers:** Domain SME + independent verifier.

## 2. Scope & assumptions
- Problem statement and objective.
- Explicit assumptions (domains, units, boundary conditions).
- Definitions of variables, operators, and symbols.
- Dependencies on upstream theorems or lemmas.

## 3. Proof walkthrough
| Step | Technique | Notes |
| --- | --- | --- |
|  | Direct / Induction / Contradiction / etc. | Highlight non-obvious jumps and link references. |

## 4. Validation checks
- [ ] Alternate method executed (e.g., induction vs. combinatorial argument).
- [ ] Edge cases verified (zero vectors, singular matrices, degenerate distributions, etc.).
- [ ] Dimensional analysis completed (units / shapes consistent at each step).
- [ ] Numerical spot-check performed (if applicable) with documented seed and tolerance.
- [ ] Automation or CAS transcript archived (Mathematica, SymPy, Coq, Lean, etc.).

## 5. Reviewer conclusions
- **Result status:** (Accepted / Accepted with notes / Rejected).
- **Observations & TODOs:**
- **Next review date:** (≤ 180 days for living documents).

Attach the completed template near the artifact (e.g., `proofs/<topic>/reviews/`) and reference it from `_META/UPDATE_LOG.md` when material changes.
