# Problem Decomposition Checklist

Use this whenever triaging a new algorithmic problem.

- **Inputs/Outputs** – record dimensions, ranges, precision, and ordering guarantees.
- **Constraints** – capture hard limits (N, edges, bit width, timeouts) and note if values vary per test case.
- **Structure hints** – look for monotonicity, substructure reuse, matroid/exchange properties, or parity.
- **State modeling** – define the minimal state representation (indices, masks, rolling arrays) before coding.
- **Verification** – list brute-force baselines, stress generators, and invariants that must hold after each step.
- **Failure modes** – enumerate off-by-one, overflow, degeneracy, and disconnected-component scenarios that need explicit handling.
