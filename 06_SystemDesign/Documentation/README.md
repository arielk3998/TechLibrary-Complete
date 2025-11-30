# Documentation & Code Review Domain

Use this domain to run documentation programs with the same rigor as code: plan authoring roadmaps, enforce review gates, measure readership, and pair AI copilots with human editors.

## Scope
- Product, API, runbook, and knowledge-base documentation.
- Review workflows (content + code) that share templates, checklists, and automation hooks.
- Documentation portals, style systems, and telemetry dashboards.

## Folder map
- `Guides/` — Program-level guardrails (review checklists, IA blueprints, automation SOPs).
- `APIDocumentation/` — Governance for OpenAPI/AsyncAPI reference sets and SDK docs.
- `TechnicalWriting/` — Tone/voice guidance plus measurement dashboards for adoption.
- `Templates/` — Ready-to-use doc and review templates.

## Governance package
- **Program operations:** `Guides/documentation-operating-model.md`, `Guides/docs-portal-change-control.md` describe ownership, backlog intake, and approval flows.
- **Quality & reviews:** `Guides/documentation-review-checklist.md`, `APIDocumentation/api-reference-governance-checklist.md`, and `TechnicalWriting/doc-tone-voice-guide.md` define baseline standards.
- **Automation & AI:** `Guides/ai-assisted-docs-sop.md` plus `APIDocumentation/postman-to-openapi-handoff-playbook.md` keep toolchains reproducible.
- **Measurement:** `TechnicalWriting/docs-measurement-dashboard.md` captures metrics; `Guides/information-architecture-blueprint.md` ensures discoverability.

## Operating cadence
1. Run weekly doc triage: prioritize requests, align authors with reviewers, and update the ledger in `_META/UPDATE_LOG.md`.
2. Block merges unless the relevant review checklist is attached (documents + code reviews).
3. Refresh KPIs (search zero-result rate, dwell time, doc NPS) monthly and feed them into `docs-measurement-dashboard.md`.
4. Audit the AI SOP each release to make sure prompting guardrails still match security/compliance requirements.

## Contribution expectations
- Start every artifact with problem statement, audience, and success metrics.
- Document source material (product spec, RFC, SME) and cite upstream standards.
- Keep templates semantically versioned (e.g., `v1.2.0`) and log changes in `_META/UPDATE_LOG.md`.
- Mirror every new resource in `ResourceIndex.md` and `_META/RESOURCE_MANIFEST.json`.

## Backlog watchlist
- Add doc-as-code pipeline samples for Antora + Docusaurus.
- Provide translation/localization workflows scoped to Tier-1 locales.
- Build reference implementations for review bots that enforce tone, terminology, and accessibility.
