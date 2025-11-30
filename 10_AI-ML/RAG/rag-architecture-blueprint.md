# RAG Architecture Blueprint

**Source of truth:** https://learn.microsoft.com/en-us/azure/architecture/ai-ml/retrieval-augmented-generation-overview

## Layers
1. **Ingestion:** Chunk authoritative content, generate embeddings, store metadata (owner, freshness, permissions).
2. **Retrieval:** Vector similarity search + optional keyword re-ranking; enforce ACL filtering.
3. **Augmentation:** Build prompt context with citations, system directives, and safety rails.
4. **Generation:** Call the model with deterministic temperature (<=0.5) and grounding references.
5. **Feedback:** Log responses, capture user votes, feed into evaluation harness.

## Design decisions
- Embedding model vs domain-specific fine-tunes.
- Freshness SLA for index rebuilds.
- Multi-tenant isolation (namespace per customer or per environment).
- Tool orchestration (LangChain, Semantic Kernel, in-house orchestrators).

## Checklist
- ✅ Data source inventory with security classification.
- ✅ Backfill job to re-embed after schema changes.
- ✅ Observability: retriever latency, hit rate, hallucination score.
- ✅ DR strategy for vector stores (replication + snapshots).
