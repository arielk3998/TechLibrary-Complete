# Service Virtualization Cheat Sheet

**Source of truth:** https://martinfowler.com/articles/mocksArentStubs.html

## Goals
- Stabilize test environments when upstream systems are unreliable or expensive.
- Enable isolated failure injection for negative-path coverage.
- Keep developers productive when dependent APIs lag behind.

## Patterns
- **Mocks:** Expect specific calls; ideal for behavior verification inside unit tests.
- **Stubs/Fakes:** Return canned data for fast deterministic runs.
- **Simulators:** Emulate full protocols for integration/system tests.

## Execution tips
- Version virtual services alongside code; ship default datasets.
- Surface latency/error knobs so CI can run resiliency suites.
- Record/replay production traffic carefully, redacting secrets pre-commit.
- Track drift between simulations and real endpoints via canary runs.
