# Languages Golden Rules

| Rule | Rationale | Enforcement |
| --- | --- | --- |
| Track approved compiler/runtime versions | Prevents AI agents and engineers from targeting unsupported toolchains | Support matrix in `Guides/` + CI smoke tests |
| Mirror upstream specs verbatim | Eliminates ambiguity when offline or when links rot | Automation pulls canonical sources; checksums recorded in manifest |
| Tie style guides to linters | Ensures style docs translate to actionable tooling | CI enforces `ruff`, `eslint`, `clang-format`, etc. |
| Document breaking-change playbooks | Coordinated upgrades avoid surprise regressions | Upgrade guides with stakeholder checklist |
| Keep language choices intentional | Avoid random tech by requiring ADR/justification for new languages | Architecture review + template ADR |
| Provide AI usage constraints per language | Stops assistants from suggesting unsafe/legacy APIs | `AI_NOTES.md` + prompt snippets per language |
