# Language Feature Rollout Template

Template for safely enabling new syntax/runtime features (pattern matching, records, macros, GC tuning).

## Checklist
- Document feature flag, compiler/runtime prerequisites, and backward-compatibility story.
- Provide sample diff showing idiomatic usage and migration steps.
- Capture lint/test updates needed (new analyzer version, additional test cases).

## Rollout stages
1. **Exploration** – feature gated to a playground repo, solicit design review.
2. **Limited beta** – 1-2 production services adopt with dual-path fallbacks.
3. **General availability** – feature allowed across org, style guides updated.

## Communication plan
- Publish RFC summary, risk assessment, and contact channel.
- Define success metrics (defect rate, adoption percentage) and review 30/60/90 days after GA.
