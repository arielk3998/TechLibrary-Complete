# Competitive Programming CI Pipeline

## Goals
- Catch WA/TLE/MLE regressions automatically before submission.
- Provide reproducible environment with deterministic compiler flags.

## Pipeline stages
1. **Lint & format** – run `clang-tidy`, `rustfmt`, or `black` depending on language.
2. **Unit tests** – execute curated input/output fixtures stored under `tests/cases`.
3. **Stress testing** – run `generator.py | solution > out` and diff against a brute-force solver.
4. **Performance budget** – benchmark with `hyperfine` and compare against stored thresholds.
5. **Packaging** – produce single-file submission via script (e.g., `python pack.py solution.cpp`).

## Tooling
- Use Dockerfile with compiler toolchains (GCC, Clang, MSVC) pinned.
- Provide `Makefile`/`justfile` targets so contributors can reproduce stages locally.
- Publish pipeline logs back into the PR for review sign-off.
