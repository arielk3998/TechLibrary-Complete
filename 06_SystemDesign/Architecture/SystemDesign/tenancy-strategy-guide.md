# Tenancy Strategy Guide

## Tenancy models
- **Single-tenant**: dedicated resources per customer; best for strict isolation/compliance.
- **Pool-per-tenant**: shared control plane, isolated data plane (namespaces, schemas).
- **True multi-tenant**: shared everything with logical isolation; highest efficiency.

## Decision factors
- Regulatory requirements (HIPAA, PCI), data residency, noisy neighbor tolerance.
- Customization needs vs. maintenance overhead.
- Cost targets and utilization profiles.

## Architecture considerations
- Identity & access: tenant-scoped auth, policy evaluation, namespace tagging.
- Data partitioning: separate schemas, shard keys, encryption keys per tenant.
- Observability: include tenant ID in metrics/logs, but guard against cardinality explosions.

## Migration playbook
1. Inventory existing tenants and workloads.
2. Define migration waves with rollback points.
3. Provide data export/import tooling and contract tests for each wave.

## References
- AWS SaaS Lens, Azure SaaS Dev Guide, Google multi-tenancy best practices.
