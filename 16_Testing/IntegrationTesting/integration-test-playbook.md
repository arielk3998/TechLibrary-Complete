# Integration Test Playbook

1. **Scope**: Validate service boundaries (database, queue, third-party API). Document dependencies and auth flows.
2. **Environment**: Use ephemeral environments or test containers. Capture docker-compose / helm manifests in repo.
3. **Data**: Seed deterministic fixtures; reset between tests. Store migration scripts with the suite.
4. **Observability**: Emit trace IDs and log context for every test run; push metrics to CI dashboards.
5. **Stability**: Implement retries with backoff only for known transient errors; fail fast otherwise.
6. **Reporting**: Publish JUnit XML + screenshots/videos for UI flows.
