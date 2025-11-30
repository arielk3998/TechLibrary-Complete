# Data Structure Selection Matrix

| Operations | Suggested Structure | Complexity | Notes |
| --- | --- | --- | --- |
| Range sum / point update | Fenwick tree | O(log n) | Requires 1-indexing; easy to implement. |
| Range sum / range update | Segment tree w/ lazy propagation | O(log n) | Document neutral element and merge function. |
| Range minimum | Sparse table | O(1) query / O(n log n) build | Static arrays only; pair with Euler tour for LCA. |
| Ordered statistics | Balanced BST / Treap | O(log n) | Provide split/merge helpers; handle duplicates. |
| Sliding window min/max | Monotonic deque | O(n) | Annotate indexes to drop stale elements. |
| 2D queries | Binary indexed tree 2D / segment tree | O(log^2 n) | Only when memory allows; consider offline sweeps otherwise. |
| Disjoint sets | DSU w/ path compression | α(n) | Track component metadata (size, parity). |

## Guidance
- Start from required operations, not from the fanciest structure.
- Capture memory budgets, especially for multi-dimensional structures.
- Provide references to reusable implementations in `KACTL` or internal libraries.
