# Multi-Language Linting Matrix

Track the minimum linting/formatting stack per language so repos opt into consistent automation.

| Language | Style | Lint | Security | Notes |
| --- | --- | --- | --- | --- |
| Python | `black` (PEP 8) | `ruff` strict | `bandit` | `pyproject.toml` centralized via template repo |
| JavaScript/TypeScript | `prettier` | `eslint` w/ company config | `npm audit` + `lockfile-lint` | Enforce `eslint --max-warnings=0` |
| Go | `gofmt` | `staticcheck` | `gosec` | Use `golangci-lint` bundle |
| C# | `dotnet format` | `StyleCopAnalyzers` | `SecurityCodeScan` | `.editorconfig` kept in repo root |
| C++ | `clang-format` | `clang-tidy` | `cppcheck --enable=security` | Config pinned per compiler version |
| Rust | `rustfmt` | `clippy --deny warnings` | `cargo audit` | Run `cargo deny` for license scan |

## Governance
- `validate-matrices.ps1` parses this table to ensure every repo references an approved config package.
- When introducing new rules, use staged rollout: warn-only for 1 week, then fail CI.

## Extension slots
Add more rows for Kotlin, Swift, SQL lint, etc., but keep columns consistent so automation stays simple.
