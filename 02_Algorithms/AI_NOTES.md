# AI Usage Notes – Algorithms Domain

## Prompt construction
- Provide full problem statements (constraints, limits, objective) so assistants can choose feasible techniques.
- Specify allowed data structures, precision, and language runtime target to avoid unsupported libraries.
- Include sample inputs/outputs plus corner cases to steer tests.

## Guardrails
- Demand complexity analysis in O-notation plus constant-factor commentary.
- Require the model to emit proof sketches (invariant, induction, cut/cycle arguments) before code is accepted.
- Block suggestions that rely on undocumented heuristics or copy entire contest solutions without attribution.

## Validation workflow
1. Generate baseline tests using stress or property-based harness (`alg-test-harness.py`).
2. Run deterministic fuzzers and compare results to a trusted implementation when available.
3. Capture benchmark data (time, memory) and store under `_META/reports/algorithms/` for future regressions.

## Incident playbook
- If AI output yields WA/TLE/MLE, log the failing case in `Guides/algorithm-testing-harness.md` and update prompts.
- For suspected plagiarism, halt rollout, notify the standards board, and purge offending snippets immediately.
