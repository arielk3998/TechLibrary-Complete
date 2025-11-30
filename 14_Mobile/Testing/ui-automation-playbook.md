# Mobile UI Automation Playbook

**Source of truth:** https://developer.android.com/training/testing/espresso and https://developer.apple.com/documentation/xctest

## Framework selection
- Android: Espresso for unit/integration, UI Automator for cross-app flows.
- iOS: XCTest / XCUITest with accessibility identifiers.
- Cross-platform: Detox (React Native), Flutter Driver / integration_test.

## Best practices
- Assign stable accessibility IDs for every interactive element.
- Keep tests deterministic: no sleep-based waits; use idling resources / predicates.
- Reset app state via deeplinks or test-only flags to avoid long setup workflows.
- Run on real devices + emulators/simulators; record differences.

## CI integration
- Shard suites by feature; retry failures with video capture.
- Export JUnit/XML reports and annotate pull requests.
- Track pass rate, average duration, and flake index (fails / retries).

## Maintenance
- Pair tests with product specs; update alongside feature changes.
- Review logs for resource leaks; ensure teardown clears user data.
