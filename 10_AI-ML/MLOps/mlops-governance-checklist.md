# MLOps Governance Checklist

**Source of truth:** https://learn.microsoft.com/en-us/azure/machine-learning/concept-responsible-ai

## Governance pillars
- **Accountability:** Assign model owners, approvers, and escalation contacts.
- **Transparency:** Track datasets, feature pipelines, model versions, and deployment history.
- **Fairness & safety:** Document bias assessments, safety mitigations, and monitoring hooks.
- **Security & privacy:** Control access to training data, secrets, and model artifacts.

## Checklist
1. Document intended use, limitations, and prohibited scenarios.
2. Capture consent/licensing for every dataset; store evidence with the model card.
3. Run responsible-AI assessments before every major release.
4. Enforce separation of duties: model authors cannot self-approve production deploys.
5. Automate monitoring for drift, bias, and safety; page owners on breach.
6. Provide rollback playbooks and shadow deployments for high-risk changes.
