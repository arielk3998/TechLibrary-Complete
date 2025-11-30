# AI Usage Notes – Standards Domain

## Prompting standards content
- Always mention the governing body (IETF, ISO, W3C) and revision year so models cite the correct version.
- Provide links to mirrored specs within this repo instead of public URLs to prevent hallucinated clauses.
- For internal playbooks, supply at least one existing template so tone and structure stay consistent.

## Guardrails
- Prohibit generation of legal interpretations; AI may summarize technical rules but final approval stays with the standards board.
- Require explicit callouts when a proposed change affects accessibility, localization, or secure coding mandates.
- Reject outputs that remove attribution/comments from mirrored standards.

## Validation
- Run `_Tools/automation/validate-matrices.ps1` to ensure new resources appear in ResourceIndex and manifest.
- When AI suggests lint rule changes, run the companion CI job (`lint-rule-diff`) before merging.
- For spec diffs, capture a `git diff --word-diff` excerpt and link it in the Update Log entry.

## Incident response
If AI-authored guidance contradicts upstream standards:
1. Revert the change immediately and notify the standards channel.
2. Add a note to this file describing the failure mode.
3. Update prompts to include the conflicting clause explicitly.
