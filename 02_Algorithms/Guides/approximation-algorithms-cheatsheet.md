# Approximation Algorithms Cheat Sheet

| Problem | Algorithm | Approximation Ratio | Notes |
| --- | --- | --- | --- |
| Vertex Cover | Greedy matching | 2-approx | Simple to implement; tie-breaking must be deterministic. |
| Metric TSP | Christofides | 1.5-approx | Requires MST + minimum perfect matching on odd nodes. |
| Set Cover | Greedy | H_n | Track cost-benefit ratio; use priority queue for speed. |
| k-Center | Greedy farthest-first | 2-approx | Works only on metric spaces. |
| Max-Cut | Randomized | 0.5 expectation | Boost via Goemans–Williamson SDP (0.878). |
| Facility Location | Primal-dual | 1.61 | Requires dual updates and facility opening tracking. |

## Implementation tips
- Document assumptions (metric properties, triangle inequality).
- Provide rounding strategies when fractional solutions appear (LP/SAP relaxations).
- Record proof outlines referencing textbooks (Vazirani, Williamson-Shmoys).
