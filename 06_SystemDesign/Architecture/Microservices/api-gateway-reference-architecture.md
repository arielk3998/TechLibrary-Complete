# API Gateway Reference Architecture

## Components
1. **Edge routers** – terminate TLS, enforce WAF rules, and forward to gateway nodes.
2. **Gateway control plane** – manages routing tables, rate limits, auth policies.
3. **Data plane** – executes request/response transformations, caching, and circuit breaking.
4. **Observability** – push logs/metrics/traces to centralized backends (OTel, Loki, Prometheus).

## Key capabilities
- Authentication/authorization via JWT validation, mTLS, or OAuth2 introspection.
- Traffic management: rate limiting, quota enforcement, weighted routing, blue/green releases.
- Protocol translation: REST↔gRPC, WebSocket termination, GraphQL federation.
- Resilience: retries with jitter, timeouts per upstream, circuit breakers, bulkheads.

## Deployment models
- Self-managed (Envoy, Kong, APISIX) vs. managed (API Gateway, Apigee).
- Multi-region active/active with global anycast or DNS-based load balancing.

## Governance
- Store routing configs in Git; enforce policy lint before deployment.
- Attach SLAs to gateway (latency < 10 ms p95, availability 99.99%).

## References
- CNCF API Gateway landscape, Envoy design docs, AWS API Gateway best practices.
