# Networking Golden Rules

1. **Source the spec first.** Any change that touches protocols must cite the governing RFC (DNS, TCP, QUIC, etc.) in docs and code reviews.
2. **Prefer reproducible captures.** Document packet captures/flow logs alongside findings; store sanitized PCAPs or `tcpdump` commands in `Tools/`.
3. **Version latency budgets.** When updating SLOs or performance numbers, date-stamp the measurement and capture environment parameters.
4. **Validate with multi-layer evidence.** Pair control-plane configs (BGP, iptables, Envoy) with data-plane traces before declaring RCA.
5. **Guard AI-assisted edits.** Follow `AI_NOTES.md`—never let AI rewrite RFC excerpts verbatim or invent protocol behavior.
6. **Archive superseded specs.** When new RFCs obsolete older versions, move the prior files to `Archive/` and log them in `ArchiveIndex.md`.
