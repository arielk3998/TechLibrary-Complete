# AI Usage Notes

AI copilots help draft format matrices and automation scripts, but we enforce these guardrails:

## Prompt guidance
- Specify media type, codec, and regulatory constraints (streaming vs. archival, GDPR, broadcast) so the assistant can target relevant specs.
- Provide representative metadata samples (anonymized EXIF/IPTC, ID3 frames) instead of full asset dumps.
- Include the applicable `GOLDEN_RULES` snippet in the system prompt before generating rollout plans.

## Validation
- Run AI-generated FFmpeg or ImageMagick commands in dry-run mode and capture logs before touching production archives.
- Cross-check spec citations—AI summaries must link to the authoritative standard (W3C, ISO, SMPTE, ECMA).
- For accessibility artifacts (captions, transcripts), require human QA to spot-check tone, speaker IDs, and timing.

## Data handling
- Strip PII, GPS coordinates, and customer identifiers from metadata fields prior to sharing with external models.
- Replace binary payloads with hashes or synthetic fixtures; never upload customer assets.

## Incident response
- If AI-authored automation corrupts an archive or removes metadata, halt the pipeline, restore from checksum-verified backups, and file an incident with Media Platform + Security.
- Attach the offending prompt/response to the incident for future tuning of these guardrails.
