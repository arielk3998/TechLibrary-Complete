# AI-Assisted Template Selector

Standardize how assistants recommend templates to builders.

## Inputs Required
- Target platform (web/mobile/desktop/api/data/infra).
- Programming languages + frameworks allowed.
- Hosting target (cloud provider, on-prem, hybrid) and compliance tags (PCI, HIPAA, FedRAMP).
- Team maturity (greenfield, migration, proof-of-concept) and timeline constraints.

## Prompt Structure
```
Given the catalog JSON below, recommend the top 3 templates for {use_case}.
For each, include:
- Fit score (0-1) with rationale referencing catalog metadata.
- Required customizations and estimated effort.
- Known limitations or constraints.
- Verification status (date) and owner contact.
Refuse to recommend if inputs are insufficient or policy conflicts exist.
```

## Guardrails
- Require assistants to cite template IDs and link to governance docs.
- Disallow recommendations for deprecated or unverified templates; instruct user to request re-verification.
- Log every recommendation with prompt hash + response for audit.

## Telemetry
- Track acceptance vs rejection rate of AI recommendations.
- Capture feedback loop (👍/👎) to improve embeddings and ranking weights.
- Correlate recommendations with project success metrics.
