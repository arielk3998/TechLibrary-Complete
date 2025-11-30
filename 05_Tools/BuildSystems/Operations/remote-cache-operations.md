# Remote Cache Operations Playbook

This runbook keeps Bazel/Gradle remote caches healthy and compliant.

## Architecture snapshot
- Multi-region Redis-compatible front doors for metadata + SHA256 verification service for blobs.
- Object storage for cold artifacts with lifecycle rules per branch.
- Alerting on hit rate, eviction rate, request latency, and digest mismatch.

## Daily checks
1. **Hit rate review** — Ensure global hit rate ≥80%. If it falls:<br>   a. Inspect recent merges for cache-busting flags.<br>   b. Verify workers share the same `--remote_instance_name`.
2. **Eviction drift** — Keep eviction <5% per hour by adjusting TTL or sharding hot targets.
3. **Digest mismatches** — Any mismatch triggers immediate cache purge for affected keys and security review.

## Maintenance operations
- **Warm cache before releases**: replay the top 200 build targets nightly using production toolchains.
- **Regional failover**: flip DNS to standby cache and invalidate old TLS certs; builds should retry automatically.
- **Cache GC**: run `bazel clean --expunge` only on dedicated janitor workers to avoid mass invalidations.

## Incident response
| Symptom | Action |
| --- | --- |
| Latency >500 ms | Scale front-door replicas and verify CDN health. |
| 401 Unauthorized | Rotate service accounts, sync IAM policies, invalidate client certs. |
| Storage nearing quota | Trigger archive job to move cold objects to Glacier and notify FinOps. |

## References
- Bazel Remote Cache Best Practices: https://bazel.build/run/remote-cache
- Gradle Enterprise Build Cache Guide: https://docs.gradle.com/enterprise/gradle-enterprise-build-cache-node/
