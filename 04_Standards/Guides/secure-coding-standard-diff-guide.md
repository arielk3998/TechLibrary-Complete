# Secure Coding Standard Diff Guide

## Purpose
When upstream organizations update secure coding rules (CERT, OWASP), this guide documents how to diff and apply changes.

## Procedure
1. Download the new release and store it in `Protocols/` with versioned filename.
2. Run `secure-standard-diff.ps1 -Baseline vN -Candidate vN+1` to highlight added/removed controls.
3. Map each change to impacted languages/frameworks and open tasks for affected repositories.
4. Update lint/scan baselines and include the diff summary in `_META/UPDATE_LOG.md`.

## Acceptance
- All CI pipelines referencing the standard point to the new version ID.
- Training/onboarding decks updated with the new rules.
