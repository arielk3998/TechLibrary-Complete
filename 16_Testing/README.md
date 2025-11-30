# Testing Reference Hub

_Last updated: 2025-11-28_

## Objective
Provide opinionated guidance and references for every stage of the testing pyramid: unit, integration, end-to-end, property-based, fuzzing, and continuous testing workflows. Each section links back to automation or framework docs so teams can move from theory to practice quickly.

## Folder Map
| Folder | Contents |
| --- | --- |
| `Guides/` | Strategy docs such as the Test Pyramid and Google Testing blog synopses. |
| `UnitTesting/`, `IntegrationTesting/`, `E2ETesting/` | Framework-specific playbooks (pytest, JUnit, Cypress, etc.). |
| `PropertyBased/`, `Fuzzing/` | Hypothesis, AFL, libFuzzer resources. |
| `Java/`, `Python/`, `JavaScript/` | Language-specific runner docs and configs. |
| `PropertyTesting/` | Cross-language property-based testing references. |
| `Tools/` (to add) | CI integrations, coverage tools, mutation testing cheat sheets.

## How to Use
1. Start with `Guides/test-pyramid-fowler.html` to align on strategy.
2. Drop into language folders for concrete CLI commands and fixtures.
3. Use fuzzing/property-based references to generate edge cases automatically.
4. Log AI-assisted test generation steps in `AI_NOTES.md` for traceability.

## Outstanding Needs
- Mutation testing checklist and tooling comparisons.
- CI templates demonstrating parallel test shards + flaky test quarantine.
- Coverage SLA definitions and monitoring guidance.
