# Media Codec Evaluation Checklist

Before introducing a new codec/container, run through this checklist.

## Interoperability
- Browser/device coverage (see https://caniuse.com for AV1/VP9/HEVC support).
- Streaming protocols supported (HLS, DASH, CMAF chunked). Ensure manifest variants stay backward compatible.
- Toolchain readiness (FFmpeg >= 6, AWS MediaConvert, Elemental, on-prem encoders).

## Licensing & cost
- Patent pools (MPEG LA, HEVC Advance, Access Advance) vs. royalty-free (AOMedia AV1/AVIF).
- Hardware decode availability to avoid CPU spikes on low-end devices.

## Quality & performance
- Run PSNR, SSIM, VMAF benchmarks against representative content.
- Document encoding presets, target bitrates, GOP structures.

## Accessibility & compliance
- Verify support for captions (CEA-608/708, WebVTT), HDR metadata (SMPTE ST 2086), color primaries.
- Confirm CTA-708 + IMSC1 passthrough for broadcast/regional requirements.

## Security
- Validate demuxers/transcoders against fuzzers (oss-fuzz coverage for Matroska/MP4) before rollout.
- Sandboxing plan for ingest services.

## Rollout plan
1. Pilot with <5% traffic.
2. Capture playback errors, CPU usage, CDN impact.
3. Provide rollback artifacts in legacy formats.

References: 
- AV1 Bitstream & Decoding Process (ISO/IEC 23094-1)
- Common Media Application Format (CMAF): ISO/IEC 23000-19
- Netflix VMAF: https://github.com/Netflix/vmaf
