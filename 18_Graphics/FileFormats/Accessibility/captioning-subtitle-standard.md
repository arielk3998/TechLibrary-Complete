# Captioning & Subtitle Standard

Ensure audio/video assets remain accessible across platforms.

## Formats
- **Primary**: WebVTT for web delivery, IMSC1 TTML for OTT/broadcast, SRT for legacy workflows.
- **Audio descriptions**: Provide separate MP3/WAV track or use ISO/IEC 14496-12 alternate audio tracks.

## Authoring requirements
- Follow FCC/ADA accuracy (≥99%), synchronicity (<2s latency), completeness, and placement guidelines.
- Include speaker identification, sound effects, and language tags (BCP 47).
- Keep line length ≤42 characters; maximum two lines per cue.

## Tooling
- Author in Subtitle Edit or AWS Transcribe batch with manual QA.
- Validate with `ttxvalidator` (for TTML) and `webvtt-lint` for WebVTT.
- Embed into HLS/DASH manifests via `<Accessibility>` descriptors.

## QA checklist
1. Spot-check 10% of cues per asset.
2. Verify multi-language packaging (English, Spanish, French) and fallback behavior.
3. Confirm HDR/dolby assets still carry captions/subtitles post-transcode.

## References
- WebVTT: https://www.w3.org/TR/webvtt1/
- IMSC1: https://www.w3.org/TR/ttml-imsc1.2/
- FCC Captioning Quality Standards: https://www.fcc.gov/general/closed-captioning-video-programming
