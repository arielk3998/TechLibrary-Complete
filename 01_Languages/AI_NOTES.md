# AI Usage Notes – Languages Domain

## Prompt design
- Always specify the language, version, and tooling stack (`Python 3.12 + Ruff`, `TypeScript 5.x + ESLint`) so assistants emit compatible code.
- Provide lint/format requirements (black, gofmt, clang-format) and target runtime constraints (browser vs. Node, microcontroller vs. server).
- Include representative snippets of existing code to enforce project idioms and module structure.

## Guardrails
- Forbid the model from inventing APIs; require citations or links to ResourceIndex entries for non-trivial suggestions.
- Require tests alongside generated code (unit snippets, property-based cases) to validate semantics.
- Reject outputs that pull dependencies from unapproved registries or violate license policies.

## Validation
- Run compiler/interpreter plus linter/formatter in CI for every AI-generated patch.
- Use static analyzers (mypy, eslint --max-warnings=0, clippy, cargo fmt --check) to catch subtle issues.
- When upgrading language versions, regenerate baseline prompts and re-run acceptance tests.

## Incident response
- If AI code introduces regressions (e.g., undefined behavior, SQL injection), roll back immediately, capture the prompt/response, and update this file with lessons learned or new constraints.
