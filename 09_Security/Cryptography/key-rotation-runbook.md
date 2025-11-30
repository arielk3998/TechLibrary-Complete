# Key Rotation Runbook

## Scope
Covers KMS CMKs, application-specific envelope keys, and API secrets.

## Rotation Cadence
- CMKs: 6 months (automated)
- Data encryption keys: 24 hours (DEK per object/session)
- API secrets / webhooks: 30 days or on incident trigger

## Procedure
1. **Prepare**: Enumerate consumers, enable dual-publish mode, update IaC with `next_key_id`.
2. **Deploy**: Issue new key material, update secrets manager, trigger config rollout via pipelines.
3. **Verify**: Run integration tests, compare encrypt/decrypt success ratios, monitor error budgets.
4. **Cutover**: Flip consumers to new key, keep old key for decrypt-only window.
5. **Retire**: Schedule key disable + destruction date; archive audit evidence.

## Automation Hooks
- Use tagging so KMS policy enforces rotation schedule.
- Emit metrics `key.rotation.age_days` and alert when >SLO.
- Store evidence (change ticket, approvals, logs) in GRC system.

## Incident Handling
If compromise suspected, perform out-of-band rotation: immediately disable old key, run forced re-encryption job, notify affected teams.
