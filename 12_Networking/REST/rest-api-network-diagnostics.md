# REST API Network Diagnostics

1. **Baseline latency**: Record p50/p95 over TLS from each region; include DNS lookup time using `dig +trace` or `nslookup`.
2. **Headers to watch**: `Via`, `X-Forwarded-*`, `traceparent`, `retry-after` to spot proxies or throttling.
3. **Retry safety**: Document idempotency keys and ensure 5xx responses list canonical error codes.
4. **Packet captures**: Filter on `tcp.port == 443` and correlate with application logs using trace IDs.
5. **Synthetic tests**: Run `curl --http2 -w "%{time_connect} %{time_starttransfer}"` in CI to catch regressions.
