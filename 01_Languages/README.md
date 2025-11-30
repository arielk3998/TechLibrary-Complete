# Programming Languages Domain

Use this domain to maintain authoritative language references, style guidance, and AI-ready prompts across the runtimes we support (Python, JavaScript/TypeScript, Java/JVM, Go, Rust, C/C++, SQL, shell). It ties together upstream specs, vendor docs, and internal rollout guidance.

## Focus areas
- Mirroring canonical specifications (ISO, ECMA, PEPs, RFCs) for offline access.
- Capturing style/idiom references and upgrade notes (e.g., PEP 8, Effective Go, Kotlin coroutines).
- Tooling baselines: compilers, formatters, linters, language servers, and package managers.
- AI guardrails so code-generation agents stay within approved language versions and lint configs.

## Folder map
- `Bash/`, `Python/`, `Rust/`, etc. contain official docs, style guides, and onboarding references.
- `Guides/` holds cross-language matrices (support tiers, interpreter upgrade plans, AI prompt packs).
- `ResourceIndex.md` inventories every mirrored artifact and feeds the manifest/telemetry jobs.

## Contribution checklist
1. Confirm licensing allows local mirroring; capture source URLs in `_META/RESOURCE_MANIFEST.json`.
2. When updating specs, archive the previous version under each language's `Archive/` folder with timestamp suffix.
3. Keep ResourceIndex entries sorted alphabetically within each language to reduce merge noise.
4. Provide checksum or version strings for large artifacts (PDFs, tarballs) so automation can verify drift.
5. Note downstream automation impact (formatter configs, toolchain containers) in the PR/commit description.
