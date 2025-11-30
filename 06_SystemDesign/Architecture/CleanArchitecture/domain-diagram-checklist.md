# Domain Diagram Checklist

Use this checklist before publishing architecture diagrams.

## Content
- Include actors, bounded contexts, and major data stores with clear ownership labels.
- Show sync vs. async communication style (solid vs. dashed arrows) and protocol (HTTP, gRPC, Kafka).
- Annotate critical SLIs (latency, TPS, durability) near each interface.

## Consistency
- Apply a single legend across all diagrams (color coding for trust zones, shape per component type).
- Number flows in execution order to aid reviewers.
- Provide linkage to ADR IDs and Jira tickets in the caption.

## Quality
- Export diagrams as SVG/PNG and include source (PlantUML/Mermaid) in repo.
- Run automated lint (Structurizr CLI, Mermaid CLI) to catch syntax errors.

## Review
- Circulate to stakeholders across platform, security, and ops; capture sign-offs.
- Store diagrams in `/Architecture/SystemDesign/diagrams/` with version stamp.
