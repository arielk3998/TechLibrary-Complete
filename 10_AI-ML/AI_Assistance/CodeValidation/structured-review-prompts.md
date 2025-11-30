# Structured Review Prompts

Prompt patterns that turn AI reviewers into deterministic code reviewers.

## Template
```
As a senior reviewer, analyze the diff below.
1. Summarize intent in one sentence.
2. List correctness risks.
3. List security/privacy concerns.
4. Point to missing tests and propose names.
5. Refuse to approve; respond with actionable comments only.
```

## Best Practices
- Feed the compiler/test errors back into the prompt so the model reasons over observed failures, not hypotheticals.
- Break large diffs into logical chunks (per package or file) to keep context windows manageable.
- Chain-of-thought: ask the reviewer to reason before suggesting changes to reduce hallucinated bugs.
- Pair with deterministic checks (secret scan, license scan) so the model focuses on logic and architecture.

## Automation Hooks
- Store prompts in source control and version them with semantic tags.
- Record prompt hashes in PR metadata to trace which reviewer prompt generated each comment.
- Run evaluation harnesses that grade AI review comments against historical bug fixes.
