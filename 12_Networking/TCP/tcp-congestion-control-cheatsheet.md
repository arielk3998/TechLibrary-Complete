# TCP Congestion Control Cheat Sheet

| Algorithm | When to use | Key knobs |
| --- | --- | --- |
| CUBIC | Default for Linux/most cloud workloads | `net.ipv4.tcp_congestion_control=cubic`, tune `tcp_notsent_lowat` for streaming. |
| BBR v2 | Latency sensitive services with shallow queues | Requires kernel 5.15+, set `tcp_bbr2_bw_rtts` for minimum gain. |
| Reno | Legacy interop/testing | Generally avoid in prod unless hardware mandates. |

## Operational Tips
- Keep RTT samples via `ss -ti` and export to Prometheus.
- Use packet captures or eBPF (`tcptop`, `tcpconnect`) to confirm pacing.
- When toggling algorithms, drain existing connections first to avoid fairness issues.
- Document any divergence from platform defaults in runbooks.
