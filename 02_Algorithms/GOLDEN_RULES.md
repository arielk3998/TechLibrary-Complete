# Algorithms Golden Rules

1. **State constraints first** – every guide must list input ranges, precision requirements, and memory ceilings before proposing an approach.
2. **Explain the proof sketch** – document invariants, induction arguments, or exchange proofs so maintainers can verify correctness quickly.
3. **Track complexity budgets** – capture both asymptotic bounds and practical limits (N≤1e5, log factors, cache behavior) for every resource.
4. **Favor deterministic fallbacks** – if randomization or approximations are used, provide failover strategies and seeding policies.
5. **Automate validation** – include property-based tests or stress harness instructions with each algorithm to keep implementations regression-free.
