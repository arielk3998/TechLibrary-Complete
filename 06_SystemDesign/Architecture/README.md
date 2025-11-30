# Architecture & Patterns Domain

This domain curates blueprints for designing resilient, evolvable systems—from API boundaries to service decomposition and capacity planning. Use it to align technical decisions with business constraints and to equip AI copilots with context when drafting diagrams or review narratives.

## Scope
- API/interface strategy (REST, gRPC, event streams) plus versioning and governance.
- Domain-driven design, bounded contexts, and layering patterns (ports/adapters, clean architecture).
- Microservice decomposition, platform partitioning, and service maturity models.
- System design fundamentals: capacity modeling, multi-tenancy, consistency/availability trade-offs.
- Architectural decision records (ADR) guidelines, review workflows, and diagram conventions.

## Folder map
- `APIDesign/` – Style guides, contract evolution, gateway guidance.
- `CleanArchitecture/` – Bounded-context blueprints, domain modeling, dependency rules.
- `DesignPatterns/` – Pattern catalogs (event-driven, Saga, CQRS, workflows).
- `Microservices/` – Service maturity matrices, platform guardrails, operational handbooks.
- `SystemDesign/` – Capacity models, tenancy, failure budgets, and scenario planning.

## Contribution checklist
1. Start with the business capability, non-functional requirements, and explicit trade-offs.
2. Cite canonical sources (e.g., RFCs, ThoughtWorks Radar, Nygard, Kleppmann) for every pattern.
3. Include diagram references or PlantUML/Mermaid snippets when discussing structure.
4. Provide measurable acceptance criteria (latency budget, error budget, scaling limit, data retention).
5. Update `ResourceIndex.md` and the manifest/log to keep instrumentation in sync when files change.
