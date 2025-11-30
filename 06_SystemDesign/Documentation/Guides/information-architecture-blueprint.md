# Documentation Information Architecture Blueprint

Standardize how we organize docs portals so users can navigate by intent.

## Core taxonomies
- **Audience:** Operator, Developer, Architect, Exec.
- **Intent:** Concept, Tutorial, Reference, Troubleshooting, Release Notes.
- **Product Surface:** API, UI, CLI, Data Plane.

## Navigation principles
1. Keep depth ≤3 levels; prefer filters over deep nesting.
2. Provide cross-links for adjacent tasks ("Before you deploy", "After you rotate").
3. Pin evergreen tasks and top incidents to landing pages.
4. Mirror the taxonomy in search facets and analytics dashboards.

## Page templates
| Template | When to use | Required sections |
| --- | --- | --- |
| Concept | Explain systems, architecture, regulations. | Overview, diagrams, glossary, related tasks. |
| Tutorial | Step-by-step from blank slate to outcome. | Prereqs, steps, validation, cleanup. |
| Reference | Parameters, APIs, CLI flags. | Schema tables, examples, error codes. |
| Troubleshooting | Known issues + fixes. | Symptom, cause, resolution, escalation. |

## Maintenance
- Review sitemap quarterly; remove or redirect low-traffic, obsolete nodes.
- Instrument search queries and "no results" outcomes; feed findings into backlog.
- For large portals, export IA blueprint (YAML/JSON) and store in source control for change reviews.

Tie IA updates to `docs-portal-change-control.md` so structural changes undergo the same scrutiny as feature launches.
