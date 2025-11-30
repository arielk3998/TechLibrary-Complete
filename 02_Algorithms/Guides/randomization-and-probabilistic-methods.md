# Randomization & Probabilistic Methods

## Techniques
- **Monte Carlo** – produce answers with bounded error probability; include verification pass to catch failures.
- **Las Vegas** – guarantee correctness, randomize running time (e.g., randomized quicksort, treaps).
- **Universal hashing** – document hash family, seed selection, and collision fallback.
- **Probabilistic method proofs** – highlight expectation, union bound, Lovász Local Lemma usage.

## Checklist
- Fix RNG seeding policy for determinism in CI (seed = SHA or timestamp override).
- Provide failure probability analysis with concrete constants (e.g., `<= 2^-30`).
- Document fallback path (repeat run, deterministic backup) when randomness misbehaves.

## Tooling
- Use `std::mt19937_64` (C++), `random.SystemRandom` (Python), or `pcg64` (Rust) with reproducible seeds.
- Instrument runs with counters to ensure randomness is effective (distribution tests).
