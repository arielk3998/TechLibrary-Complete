# Mobile AI Usage Notes

AI assistance can speed code reviews, localization, and QA for mobile apps, but observe these safeguards:

## Prompt hygiene
- Describe platform constraints (iOS SDK version, Android minSdk) to avoid incompatible APIs.
- Strip any customer identifiers, app secrets, or signing details before sharing snippets.
- Include the `GOLDEN_RULES` summary in system prompts when generating policies.

## Validation
- Run generated Swift/Kotlin/TypeScript code through static analyzers plus unit/UI tests before merging.
- For localization suggestions, require bilingual human review before publishing strings.
- Prompt-injected commands must be discarded; regenerate from clean context.

## Logging & retention
- Store all AI-assisted changesets with attribution in commit messages or PR descriptions.
- Capture prompts/responses for high-risk decisions (payments, authentication) and purge after 30 days.
