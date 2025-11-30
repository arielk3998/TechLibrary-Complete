# Documentation Templates

_Last updated: 2025-11-26_

Use these canonical layouts whenever you add or refresh per-folder docs. Both templates are intentionally rigid so downstream tools (Git scrapers, AI assistants, search dashboards) can extract structured data with zero guesswork.

---

## README.md Template

1. **Front Matter**
   - `# <Folder Name>`
   - `_Scope: <one-line domain statement>_`
   - Quick links table (README, GOLDEN_RULES, matrices, templates, tools).
2. **Mission & Outcomes**
   - 2–3 bullet summary describing the problems this folder solves.
   - "Success looks like" checklist referencing measurable artifacts.
3. **Directory Layout (Machine-Readable)**
   - Markdown table with `Path | Purpose | Key Inputs | Outputs | Update Cadence` columns.
   - Include relative links for every subfolder/file.
4. **Pipelines & Dependencies**
   - Bullet list of upstream/downstream folders; include cross-links (e.g., `_MATRIX/FEATURE_INDEX.json`).
   - Call out required automation scripts.
5. **Usage Recipes**
   - List the top 3 workflows (e.g., "Build new API"), each with `Steps`, `Tools`, `Validation` sub-bullets.
6. **AI Tags**
   - Single line `AI_TAGS: [semantic-search, api-design, ...]`.

> Keep sections in this order. If a data point is unknown, write `TBD` so quality sweeps can pick it up.

---

## GOLDEN_RULES.md Template

1. **Guiding Principles**
   - Table with columns `Rule | Rationale | Enforced By | Violations trigger`.
2. **Do/Don't Table**
   - 4 rows at least, aligned with the most abused workflows.
3. **Checklists**
   - Provide separate, numbered checklists for `Design`, `Implementation`, `Validation`.
4. **Anti-Patterns Watchlist**
   - Bullet list linking to `_MATRIX/FUNCTION_LOOKUP.md`, `18_ErrorSolutions`, or other remediation docs.
5. **Escalation Path**
   - Explicit instructions for when/where to seek help (Slack channel, backlog label, etc.).
6. **Sign-off Requirements**
   - Statement that references `_Tools/update_scripts` or Git workflow.

> Every rule should map to an auditable artifact (test, script, checklist). Reference file paths so compliance tooling stays trivial.
