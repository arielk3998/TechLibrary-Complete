# AI Usage Notes — DevOps Domain

## Grounding Prompts
- Always include the target stack and local references, e.g., `See 08_DevOps/CICD/github-actions-docs-home.html` or `08_DevOps/Monitoring/prometheus-recording-rules.html` so assistants cite mirrored docs.
- Provide desired deployment strategy (blue/green, canary, progressive delivery) plus environment context (dev/stage/prod) to avoid unsafe assumptions.

## Validation Checklist
1. **Static checks:** `actionlint`, `tflint`, `terraform validate`, `kubectl apply --dry-run=client`, `docker build --no-cache`.
2. **Security:** run dependency and container scans (Trivy, Grype), verify SBOM, and ensure secrets come from vault references.
3. **Observability:** require AI-generated services to expose Prometheus metrics and tracing exporters up front.
4. **Rollback plan:** ask the assistant to outline failure detection signals + rollback steps before implementing risky deployments.

## Preferred Output Formats
- GitHub Actions YAML (with reusable workflows), Terraform modules, Helm charts, Kustomize overlays, and Prometheus rule groups.
- Markdown runbooks referencing `08_DevOps/GOLDEN_RULES.md` for governance.

## Anti-Patterns to Reject
- Fetching remote scripts at runtime without pinning versions.
- Building Docker images with `latest` tags or multi-stage pipelines lacking `--pull` safeguards.
- Embedding secrets or tokens directly in YAML/JSON.
- Skipping artifact provenance or failing to emit logs/metrics.

Store reviewed AI responses alongside code (e.g., `docs/ai-design-notes.md`) so future audits can trace decisions.
