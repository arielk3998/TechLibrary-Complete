# HTTP/2 Performance Tuning Notes

- **Connection reuse:** Keep a pool per origin; limit max streams (~100) to avoid head-of-line blocking when backends are slow.
- **Priorities:** Modern browsers ignore priority trees. Use server-driven scheduling (e.g., adaptive queueing) instead.
- **HPACK compression:** Monitor dynamic table size; clear on error to avoid desync.
- **TLS:** Enable ALPN negotiation for `h2`; disable TLS session tickets when regulators require forward secrecy.
- **Observability:** Export per-stream latency, frame error counts, and GOAWAY reasons.
