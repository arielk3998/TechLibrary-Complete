# Mathematics Reference Refresh SOP

This SOP keeps mirrored textbooks, cheat sheets, and courseware current so downstream teams never rely on stale formulas.

## Cadence
| Resource Type | Default Interval |
| --- | --- |
| University course pages / lecture notes | 30 days during semester, 90 days otherwise |
| Textbooks / PDFs | 180 days or immediately upon new edition |
| Wikipedia snapshots | 30 days |
| Cheat sheets / quick refs | 60 days |

## Workflow
1. **Inventory:** Pull the existing entries from `_META/RESOURCE_MANIFEST.json` tagged `Mathematics`.
2. **Check upstream:** Compare hashes, HTTP `Last-Modified`, or edition numbers.
3. **Download + verify:** Use hash comparison (SHA-256) and store archives under `Archive/` when versions change.
4. **Update metadata:** Record `last_verified` timestamp, checksum, and any size changes.
5. **Log updates:** Append entries to `_META/UPDATE_LOG.md` with resource IDs and actions (downloaded, verified, archived).

## Escalation
- If a source disappears, create an issue and search for alternative hosting (library mirror, Internet Archive). Document the change in the manifest.
- When licensing terms shift, pause redistribution, notify Legal, and annotate the manifest entry with the new constraints.

## Automation hooks
- Add each resource to the refresh scheduler (cron/task) with the cadence above.
- Emit telemetry to `_MATRIX/COVERAGE_STATUS.json` whenever freshness exceeds SLA thresholds.

Follow this SOP before marking Mathematics coverage as 100% in any report.
