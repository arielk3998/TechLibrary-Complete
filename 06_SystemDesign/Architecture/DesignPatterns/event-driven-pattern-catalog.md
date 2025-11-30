# Event-Driven Pattern Catalog

| Pattern | Use Case | Key Decisions | References |
| --- | --- | --- | --- |
| Event Carried State Transfer | Keep read models in sync without synchronous calls | Define schema ownership, versioning, replay policy | Fowler EDA, Kleppmann Chapters 11-12 |
| Event Sourcing | Capture immutable history for auditing and temporal queries | Choose append-only log, snapshot cadence, idempotent handlers | Greg Young Event Sourcing, CNCF Serverless WG |
| CQRS | Separate write and read models for scaling/SLAs | Decide consistency lag, projection storage, command validation | Vernon's Implementing DDD |
| Outbox Pattern | Ensure transactional publish of events alongside DB writes | Choose CDC mechanism, dedupe strategy, fallback queue | Debezium Outbox docs |
| Choreography Saga | Coordinate multi-service workflows via events | Establish compensating actions, timeout handler, ordering keys | Nygard Release It!, Microservices.io |

## Implementation notes
- Standardize event envelope (id, type, source, time, schema version).
- Provide schema registry integration and backward/forward compatibility tests.
- Capture observability: event age, consumer lag, handler retry metrics.
