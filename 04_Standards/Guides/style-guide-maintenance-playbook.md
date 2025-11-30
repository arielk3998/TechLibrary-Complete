# Style Guide Maintenance Playbook

## Objectives
Keep organizational style guides aligned with upstream ecosystems while documenting every modification.

## Cadence
- Run quarterly reviews comparing internal guidance with upstream languages/frameworks.
- Kick off ad-hoc reviews when a new compiler or major framework release lands.

## Workflow
1. Collect feedback from code review tooling (common nit tags, lint suppressions).
2. Map each feedback cluster to a rule: update, remove, or add.
3. Run `styleguide-diff.ps1` to produce before/after snippets for sign-off.
4. File a change request referencing ResourceIndex entries and automation rollouts.

## Exit criteria
- Change log updated.
- Corresponding lint/formatter configs shipped.
- Update Log entry cites affected repositories.
