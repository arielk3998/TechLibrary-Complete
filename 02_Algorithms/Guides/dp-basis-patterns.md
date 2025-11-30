# Dynamic Programming Basis Patterns

| Pattern | State Definition | Transition Notes | Memory Tricks |
| --- | --- | --- | --- |
| 1D prefix DP | `dp[i]` | Depends on prefix/suffix ranges; precompute prefix sums to avoid O(n^2). | Rolling arrays when only previous state needed. |
| 2D grid DP | `dp[r][c]` | Directional dependencies (up/left/diag); handle obstacles. | Use one row buffer when transitions only reference previous row. |
| Bitmask DP | `dp[mask][last]` | Limit to N≤20; precompute popcounts and iterate subsets efficiently. | Use `__builtin_ctz` to iterate next bit. |
| Divide & conquer DP | `dp[k][i]` | Requires quadrangle inequality or monotone opt. | Document proof of monotonicity. |
| Knuth optimization | `dp[i][j]` | Applies to interval DP with quadrangle inequality; track optimal `k`. | Store argmins for reuse. |
| DP on trees | `dp[u]` / `dp[u][state]` | Use rerooting to reuse child contributions. | Flatten tree via Euler order to leverage prefix sums. |

## Best practices
- Always record base cases and modulo arithmetic in the problem statement.
- Validate transitions on minimal instances (N=1/2) and random stress.
- Document iteration order and reason about overflow (use 64-bit or modular wrappers as needed).
