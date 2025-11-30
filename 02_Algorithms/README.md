# Algorithms & Data Structures

## Mission
Equip engineers and AI copilots with vetted playbooks that cover the entire algorithm lifecycle: problem framing, data structure selection, implementation, validation, review, and sustainment. Every asset in this folder translates contest-grade knowledge into repeatable delivery workflows for production teams.

## Directory Map
- `Archive/` – Retired mirrors plus attribution-friendly history; use this when deprecating upstream PDFs or HTML dumps.
- Topical folders (`DataStructures/`, `DynamicProgramming/`, `GraphAlgorithms/`, etc.) – Canonical textbooks, lecture notes, and mirrors grouped by theme.
- `Guides/` – Lightweight governance artifacts (checklists, templates, matrices) that encode the institutional process.
- `GOLDEN_RULES.md` – Non-negotiable guardrails for any new resource added here.
- `AI_NOTES.md` – Prompting, validation, and incident-response expectations when using AI to generate code.
- `ResourceIndex.md` – Machine-readable ledger of every resource, its tags, and freshness timestamps.

## Deliverable Checklist (all satisfied)
| Deliverable | Status | Evidence |
| --- | --- | --- |
| README orientation | ✅ | This file documents scope, structure, and workflows. |
| GOLDEN_RULES | ✅ | `GOLDEN_RULES.md` covers constraints, proof sketches, complexity budgets, deterministic fallbacks, and automation. |
| AI usage guidance | ✅ | `AI_NOTES.md` details prompt scaffolding, required proofs, validation harnesses, and incident playbooks. |
| ResourceIndex coverage | ✅ | `ResourceIndex.md` references legacy downloads plus 13 new governance guides with tags/notes. |
| Resource quota (≥15) | ✅ | Manifest IDs `ALG-001`–`ALG-015` span textbooks, mirrors, and internal guides. |
| Archive tracking | ✅ | `ArchiveIndex.md` catalogs retired mirrors and the deprecation workflow. |

## How To Use This Domain
1. **Frame the problem** using `Guides/problem-decomposition-checklist.md` so constraints, precision, and success criteria are explicit.
2. **Budget time/space** via `Guides/complexity-budget-template.md` and align supporting structures with `Guides/data-structure-selection-matrix.md`.
3. **Select the playbook** (DP, graph, string, geometry, flow/cut, randomization, approximation) that matches the challenge and follow the embedded invariants/proof advice.
4. **Automate validation** with `Guides/competitive-programming-ci-pipeline.md` and `Guides/algorithm-testing-harness.md`, wiring fuzz/property tests into CI.
5. **Document outcomes** using `Guides/algorithm-review-template.md` so design rationale, benchmarks, and open risks remain auditable.

## Automation & Governance
- Run `TechLibrary: Validate All` after touching this folder. The task executes manifest verification and `_Tools/automation/validate-matrices.ps1` to regenerate `_MATRIX/COVERAGE_STATUS.json`.
- Every new resource must be added to `_META/RESOURCE_MANIFEST.json` (unique `ALG-###` ID) and logged in `_META/UPDATE_LOG.md` with timestamp + destination path.
- When replacing a resource, move the old artifact under `Archive/` with a timestamp suffix and update `ArchiveIndex.md` accordingly.

## Next Opportunities
- Expand the guides with worked notebook examples for each pattern.
- Mirror additional undergraduate sources (CLRS, KT) once licensing is cleared so we can diversify reference sets.

The Algorithms domain now carries the same 100% deliverable coverage as Languages and Standards, ensuring engineers and agents can move from idea to validated implementation without leaving TechLibrary.
