# Test Strategy Checklist

- Define the target release cadence and gates per environment.
- Map the testing pyramid percentages (unit/integration/e2e) and track in CI dashboards.
- Document data management plans for tests (seed scripts, anonymization, reset frequency).
- Specify tooling per layer (pytest, Playwright, k6, etc.) and owners.
- Capture SLAs: coverage %, build time budget, flaky test SLO, triage response time.
