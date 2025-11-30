# Graph Algorithm Playbook

| Scenario | Recommended Technique | Preconditions | Notes |
| --- | --- | --- | --- |
| Unweighted shortest path | BFS / 0-1 BFS | Non-negative weights (0/1 for 0-1 BFS) | Use deque for 0-1 BFS |
| Weighted shortest path | Dijkstra / Dial's / SPFA | Non-negative weights | Switch to Dial's for small integer weights |
| Negative cycle detection | Bellman-Ford / SPFA cycle check | Weighted graph | Re-run relaxation N times to surface cycle |
| Min cut / max flow | Dinic / Push-Relabel | Directed capacities | Document scaling heuristics |
| Strongly connected components | Kosaraju / Tarjan | Directed graph | Provide topological condensation |
| Topological ordering | Kahn / DFS order | DAG | Track multiple valid orders |
| Tree queries | Binary lifting / Euler Tour + RMQ | Rooted tree | Precompute parent table |

## Checklist
- Normalize node indexing and multi-edge handling.
- Confirm graph density to select adjacency matrix vs. list vs. CSR.
- Record complexity in terms of V/E and annotate memory usage for adjacency structure.
- Provide sample instrumentation (degrees, component counts) for debugging.
