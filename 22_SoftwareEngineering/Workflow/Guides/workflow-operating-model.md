# Workflow Operating Model

## Roles
- **Workflow Owner:** Maintains process documentation, KPIs, and improvement backlog.
- **Change Shepherd:** Coordinates individual changes through approvals, testing, and release.
- **CAB Lead:** Facilitates high-risk reviews and enforces risk scoring.
- **Telemetry Analyst:** Keeps dashboards current and automates data collection.

## Cadences
| Cadence | Purpose | Participants | Outputs |
| --- | --- | --- | --- |
| Daily standup | Surface blockers in workflow stages | Workflow owner + component leads | Updated board, escalations |
| Weekly flow review | Inspect WIP limits, lead time, throughput | Product, Eng, SRE | Actions to rebalance work |
| Monthly CAB | Review high-risk changes, incidents | CAB lead, change owners, security | Approvals, mitigation tasks |
| Quarterly retro | Evaluate workflow health metrics | Exec sponsors, workflow team | Roadmap for improvements |

## Artifacts
- **Workflow Blueprint:** Visio/Mermaid diagram with entry/exit criteria.
- **Risk Matrix:** Numerical scoring + automation rules.
- **Automation Inventory:** Mapping between workflow stages and tooling (Jira, ServiceNow, GitHub, Slack).
- **Knowledge Base:** Links to runbooks, SOPs, AI prompts.

## Governance
- Enforce WIP limits per lane to avoid thrash.
- Tie SLAs (e.g., triage < 24h) to OKRs.
- Require sign-offs captured in ticketing system; no approvals via chat-only conversations.
