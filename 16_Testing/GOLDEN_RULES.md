# Testing Golden Rules

1. **Automate at every layer.** Unit tests run on every commit, integration tests nightly, end-to-end before release.
2. **Own your flakiness.** Tag flaky tests, quarantine them, and create follow-up tickets within 24 hours.
3. **Traceability first.** Every bug needs a failing test reproduction before closing the issue.
4. **Keep fixtures honest.** Shared test data must live in version control with clear reset scripts.
5. **AI assistance != approval.** AI-generated tests must be reviewed by a domain engineer; note prompts and results in the PR.
6. **Archive obsolete suites.** When frameworks are retired, move docs to `Archive/` and note it in `ArchiveIndex.md`.
