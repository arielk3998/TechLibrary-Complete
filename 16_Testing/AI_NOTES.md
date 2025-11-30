# AI Usage Notes — Testing Domain

- Use AI to draft test cases only when you can supply concrete inputs/outputs; never ask for “creative” guesses about system behavior.
- Capture prompts, model name, and validation steps in the PR description or test plan.
- Do not store production data in AI prompts. Redact identifiers or work against synthetic datasets.
- Require a human maintainer to run generated tests locally and review diffs before commit.
- Reject AI output that cites nonexistent APIs or frameworks; verify with official docs first.
