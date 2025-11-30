# Unit Test Practices

- Keep tests deterministic: avoid network, clock, or filesystem dependencies without fakes.
- Prefer AAA (Arrange, Act, Assert) structure; fail fast with descriptive messages.
- Use parameterized tests for combinatorial coverage instead of copy/paste cases.
- Enforce naming convention `<MethodUnderTest>_<Scenario>_<ExpectedOutcome>`.
- Run unit tests in <2 minutes locally; fail CI if runtime exceeds budget.
