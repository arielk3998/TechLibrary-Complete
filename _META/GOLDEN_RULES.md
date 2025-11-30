# _META Golden Rules

_Scope: Manifest accuracy, update logging, and documentation template governance._

## Guiding Principles

| Rule | Rationale | Enforced By | Violations trigger |
| --- | --- | --- | --- |
| Manifest first, download second | Prevents orphaned files and unclear licensing | `_META/RESOURCE_MANIFEST.json` diff checks | Block download jobs |
| Every change logged | Ensures audit trail for roadmap and compliance | `_META/UPDATE_LOG.md` reviewer gate | Revert or follow-up entry |
| Templates stay consistent | Keeps AI parsing reliable | `DOCUMENTATION_TEMPLATES.md` + lint | Folder flagged in GAP_ANALYSIS |
| Hashes prove integrity | Detects tampering/corruption | `Get-FileHash` + manifest checksums | Mandatory re-download |

## Do / Don't Table

| Do | Don't |
| --- | --- |
| Do capture source URL, license, checksum, storage path for every entry. | Don't leave placeholder `TBD` in the manifest longer than 24h. |
| Do write update log entries in reverse chronological order with ISO timestamps. | Don't batch unrelated changes into one log line. |
| Do reference matrix/template IDs when noting changes. | Don't describe updates without pointing to the affected files. |
| Do update documentation templates before editing dozens of folders. | Don't freestyle README/GOLDEN formats per folder. |

## Checklists

### Design

1. Confirm whether the change affects manifest data, logging, or template structure.
2. Identify automation/hooks (download scripts, lint) affected by the change.
3. Draft rollback notes in case metadata corrupts downstream pipelines.

### Implementation

1. Update manifest/template files with atomic commits.
2. Run schema or lint checks (JSON validation, markdown lint).
3. Notify owners of downstream folders (e.g., `_MATRIX`, `20_ProjectTemplates`).

### Validation

1. Re-run download/freshness scripts if manifest changed.
2. Diff UPDATE_LOG to confirm entry formatting matches expectations.
3. Spot-check a random sample of files referencing the manifest/template.

## Anti-Patterns Watchlist

- Downloading resources before they appear in the manifest.
- Forgetting to include reviewers or ticket IDs in `UPDATE_LOG.md`.
- Modifying template structure without communicating to documentation owners.

## Escalation Path

- Ping `#techlibrary-meta` with manifest entry ID + issue summary.
- Open a meta-governance ticket if lint/automation needs updating.
- For checksum drift, pause download jobs via `_Tools/update_scripts` until resolved.

## Sign-off Requirements

- Changes to manifest schema or template layout require approval from both content and automation owners.
- Update log entries must include date (ISO 8601), author, assets touched, and verification status.
- Manifest additions finish only after you verify hashes, storage path, and retrieval command.
