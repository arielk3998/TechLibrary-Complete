# Documentation Operating Model

Define ownership and workflows so documentation stays current.

## Roles
- **Program lead:** Owns roadmap, triage, and funding.
- **Content owners:** Align docs with product areas; accountable for freshness.
- **Review council:** Cross-functional SMEs who approve publishing standards.
- **Automation steward:** Maintains pipelines, linters, and analytics.

## Intake workflow
1. Log requests in the documentation board with audience, intent, and deadlines.
2. Triage weekly—accept, defer, or merge with existing backlog items.
3. Assign author + reviewer pair; set SLA (draft, review, publish dates).

## Production stages
| Stage | Definition of Done | Tools |
| --- | --- | --- |
| Draft | Outline, audience, success metrics, sources attached. | Doc-as-code repo, templates. |
| Review | Checklists completed, inline comments resolved, linters passed. | Vale, markdownlint, PR bots. |
| Publish | Site build succeeds, telemetry tags added, changelog updated. | Antora/Docusaurus, CDN.| 
| Sustain | Freshness SLA tracked, incidents resolved, archive decisions recorded. | Dashboard, Update Log. |

## Governance cadences
- **Weekly:** Triage + unblock writers.
- **Monthly:** Review KPIs (traffic, search failures, CSAT) and adjust backlog.
- **Quarterly:** Audit random docs for style/accessibility + refresh glossaries.

## Escalation
- Out-of-date critical doc (>SLA) → open incident, assign owner, publish status.
- Missing accessibility proof → block release until resolved.

Link this operating model in README files and onboarding guides so every author understands expectations.
