# AI Usage Notes

These notes document how we use AI assistance within the Build Systems domain.

## Prompt hygiene
- Always include the target toolchain (e.g., Bazel 7, Gradle 8.5, pnpm 9) and execution environment (self-hosted runners, GitHub-hosted, Buildkite) in the system prompt.
- Paste the relevant snippet of `WORKSPACE`, `CMakeLists.txt`, or pipeline YAML rather than the entire repository.
- Remind copilots of the current `GOLDEN_RULES`—especially hermetic execution and provenance requirements—before asking for automation changes.

## Validation expectations
- AI-generated build files must run in dry-run or `--nobuild` mode first, then land behind feature flags for one pipeline before broad rollout.
- Capture profiler output (Bazel `--profile`, Gradle Build Scan, GitHub Actions `ACTIONS_STEP_DEBUG`) to confirm performance claims.
- Never accept AI-authored supply-chain policy changes (SBOM, signing, attestations) without a manual security review.

## Data handling
- Strip secrets (service-account JSON, signing keys, cache tokens) before sharing logs with external models; redact hostnames that reveal internal topology.
- Truncate log excerpts to <1,000 lines and prefer synthetic reproduction steps if stack traces contain sensitive filenames.

## Incident response
- If an AI-suggested change corrupts caches or produces unsigned artifacts, halt the pipeline, rotate the impacted credentials, and file an incident with Build Engineering + Security.
- Keep the full prompt/response pair for root-cause analysis and update these guardrails if we detect a new failure mode.
