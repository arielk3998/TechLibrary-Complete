# Device Lab Strategy

**Source of truth:** https://docs.aws.amazon.com/devicefarm/latest/developerguide/welcome.html and https://firebase.google.com/docs/test-lab

## Goals
- Provide reliable coverage across OS versions, screen sizes, chipsets, and locales.
- Automate smoke/regression tests per pull request and nightly builds.
- Enable exploratory testing on high-priority physical devices.

## Lab setup
- Mix cloud device farms (AWS Device Farm, Firebase Test Lab) with in-house racks for debugging.
- Track inventory, OS versions, and maintenance schedule.
- Standardize USB hubs, power delivery, and cooling to avoid flakiness.

## Test orchestration
- Use test matrices grouping by OS major version and device tier.
- Parallelize suites, collect logs/video/screenshots, and upload to storage.
- Tag flaky tests and quarantine until stabilized.

## Governance
- Require booking/logging for physical devices.
- Sanitize test data and reset devices between runs (factory reset / scripts).
- Monitor utilization, queue times, and failure rates in dashboards.
