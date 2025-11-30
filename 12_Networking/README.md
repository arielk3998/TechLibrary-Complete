# Networking Reference Hub

_Last updated: 2025-11-28_

## Mission
Provide practical guidance, standards, and tooling notes for building reliable networked systems—from RFC-level protocols to tracing packets in production. Each folder maps back to a capability in `_MATRIX/FEATURE_INDEX.json` so you can trace requirements to concrete references.

## Folder Map
| Folder | Focus |
| --- | --- |
| `RFCs/` | Authoritative protocol specs (TCP, DNS, IP, QUIC, HTTP/3). |
| `HTTP/`, `HTTP3/` | HTTP semantics, performance tuning, and emerging transports. |
| `TCP/`, `TCP_UDP/` | Transport behavior, congestion control, troubleshooting. |
| `QUIC/`, `HTTP3/` | Modern secure transports leveraging UDP + TLS 1.3. |
| `BPF/`, `XDP/` | Kernel-level observability and packet processing.
| `Tools/` | Wireshark, iproute2 cheat sheets, PCAP workflows.
| `Linux/` | System-level networking commands and tuning knobs.
| `GraphQL/`, `REST/`, `gRPC/` | API-layer protocols layered atop HTTP/2+/3.

## How to Use
1. Start with RFCs or transport guides to anchor fundamentals.
2. Jump into tooling (Wireshark, iproute2, BPF) for diagnostics.
3. Reference protocol-specific folders when designing APIs or troubleshooting latency.
4. Keep AI-assisted changes aligned with `AI_NOTES.md` guardrails.

## Outstanding Needs
- Traffic replay playbooks for QUIC + HTTP/3.
- Sample eBPF programs for packet capture and flow classification.
- Link monitoring dashboards (Grafana, Prometheus) to networking SLOs.
