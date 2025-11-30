# Documentation Review Checklist

Use this checklist before publishing any customer-facing doc or knowledge-base article.

## Metadata
- [ ] Title, summary, and audience fields populated.
- [ ] Version, owner, and review date recorded.
- [ ] Source links (RFCs, specs, tickets) included.

## Structure & accessibility
- [ ] Headings nested properly (H1→H2→H3) with descriptive labels.
- [ ] Lists, tables, and code blocks have captions or introductions.
- [ ] Images include alt text; videos have captions.
- [ ] Color contrast meets WCAG AA.

## Accuracy & completeness
- [ ] Steps/tasks tested end-to-end in the target environment.
- [ ] Warnings/cautions documented for risky operations.
- [ ] Metrics, limits, and defaults verified against the current release.
- [ ] Example requests/responses updated with latest APIs.

## Style & tone
- [ ] Uses approved voice (confident, concise, inclusive).
- [ ] Glossary terms consistent; no deprecated terminology.
- [ ] Acronyms expanded on first use.

## Compliance & privacy
- [ ] No secrets, user data, or customer identifiers.
- [ ] Licensing or patent statements present when required.

## Automation sign-off
- [ ] Vale/markdownlint/links checks passed.
- [ ] Preview build succeeded (docs-as-code pipeline).

Attach this checklist (with reviewer initials + date) to the pull request or ticket for auditability.
