# Flow / Cut Design Notes

## Max-flow checklist
- Choose algorithm based on graph size (Dinic for <2e5 edges, Push-Relabel for denser graphs).
- Build residual graph explicitly; store reverse edge indices for O(1) updates.
- Document capacity units and whether edges are directed or undirected.
- Add super-source/sink helpers for multi-source/multi-sink problems.

## Min-cut / Applications
- Capture partitions after final BFS/DFS of residual graph.
- Map cut edges back to domain objects (services, pipes, tasks) and record capacity usage.

## Validation
- Verify flow conservation and capacity constraints post-computation.
- Use integral capacities to avoid floating precision; when doubles required, use EPS comparisons.
- Provide sample instrumentation (level graphs, blocking flow stats) for debugging.
