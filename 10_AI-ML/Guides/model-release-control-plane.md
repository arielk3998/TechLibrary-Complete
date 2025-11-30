# Model Release Control Plane

Standardize AI/ML shipping by enforcing the same checkpoints across models, prompts, and indexes.

## Stages
1. **Candidate** – Model artifacts built, automated unit tests green.
2. **Shadow** – Traffic mirrored in read-only mode, outputs compared to baseline.
3. **Limited GA** – Restricted tenant cohort, enhanced logging enabled.
4. **Full GA** – Global availability with rollback kit on standby.

## Required artifacts per stage
| Stage | Evidence |
| --- | --- |
| Candidate | Model card, data sheet, vulnerability scan results |
| Shadow | `llm-evaluation-slice-matrix.md` results + drift telemetry |
| Limited GA | Pager playbook links, `agent-safeguards-playbook.md` review sign-off |
| Full GA | Cost forecast, rollback command sheet, customer comms template |

## Approvals & automation
- Use change management tickets with checklists referencing this file; require Responsible AI + platform sign-off.
- Gate deployment pipelines on manifest entries (ID, checksum, provenance) plus coverage metrics.
- Auto-create rollback bundles (previous model, prompts, indexes) and store them with encrypted access control.

## Post-release
- Run 24h heightened monitoring: alert on error deltas >2x baseline or safety violations >0.5%.
- Conduct release retro within 72h; capture actions in `_META/UPDATE_LOG.md` if manifest changes were involved.
- Feed observed gaps back into `GOLDEN_RULES.md` and prompt templates.
