# RAG Evaluation Playbook

**Source of truth:** https://docs.llamaindex.ai/en/stable/guides/evaluation/

## Metrics
- **Groundedness:** Does each answer cite retrieved passages? Use binary or 5-point scale.
- **Relevance:** Are retrieved chunks actually useful to the user query?
- **Faithfulness:** Does the model invent facts? Check with fact-check prompts or human reviewers.
- **Latency:** Retrieval + generation percentile latency vs SLA.

## Workflow
1. Build a labeled dataset of (question, answer, references, verdict).
2. Run automated evaluators (LLM-as-a-judge or lexical similarity) for daily regressions.
3. Sample failures for human review, tagging cause (retrieval miss, chunk, prompt, model).
4. Feed verdicts into dashboards and release gates.

## Tooling tips
- Keep evaluation prompts versioned and diffable.
- Compare multiple retrievers (BM25 + vector) to isolate issues.
- Export metrics to observability stack with rollups per domain/customer.
