# Language Support Lifecycle Calendar

## Purpose
Keep an authoritative schedule of upstream language milestones so platform teams can plan refreshes, deprecations, and support statements without scrambling.

## Lifecycle bands
| Band | Definition | Policy knobs |
| --- | --- | --- |
| Core | Runtime or compiler powers business critical services | Backport CVEs within 24h, dual-track LTS + current release |
| Strategic | Used by multiple orgs but not core revenue | Patch within 5 days, tie support window to vendor LTS |
| Opportunistic | Experimental or single-team | Security fixes best effort, sunset within 12 months of GA |

## Calendar workflow
1. Mirror upstream roadmaps (Python PEP 569, Java release cadence, TypeScript roadmap) into `_META/roadmaps`.
2. Every quarter, review vendor announcements and update this calendar.
3. Publish a delta digest in Slack + TechLibrary home to notify maintainers.

## Template
```
Language: <name>
Tier: <Core|Strategic|Opportunistic>
Owner: <team>
Current Version: <x.y>
Next Upgrade Decision: <date>
Grace period end: <date>
Notes:
- CVE backlog status
- Tooling dependencies (linters, formatters, CI images)
```

## Automation hooks
- Feed the table into `_Tools/automation/validate-matrices.ps1` to ensure every Core language lists an owner and upgrade decision date.
- Emit ICS exports so stakeholders can subscribe to release dates.
