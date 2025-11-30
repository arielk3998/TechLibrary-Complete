# FamilyPhotos Golden Rules

## Guiding Principles

| Rule | Rationale | Enforced By | Violations trigger |
| --- | --- | --- | --- |
| Deterministic hashing | Reproducible results across runs | Tests + pinned deps | Block until fixed |
| Threshold discipline | Justify changes with benchmarks | PR checklist | Require evidence |
| Export contract | Stable JSON schema for UI/automation | CLI `--json --out` | Version bump + changelog |
| Traceability | Cross-link `_MATRIX` entries | README links | Block until linked |

## Do / Don't

| Do | Don't |
| --- | --- |
| Keep CLI output stable | Break schema without versioning |
| Validate images before hashing | Assume all files are readable |
| Use `INSERT OR IGNORE` for DB | Create duplicate rows |

## Checklists

### Design

1. Define threshold and rationale.
2. Document input corpus assumptions.

### Implementation

1. Guard file IO and handle errors.
2. Add BK-tree path for scale.
3. Keep functions typed and small.

### Validation

1. Unit tests for hashing and grouping.
2. Smoke test `scan-fast --json --out` on sample set.
3. Verify DB indices exist.

## Sign-off Requirements

- All checklists complete
- README updated with new flags/outputs
- Tests green
