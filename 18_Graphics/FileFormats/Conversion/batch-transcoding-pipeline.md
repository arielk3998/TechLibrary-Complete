# Batch Transcoding Pipeline

Automate media format migrations (e.g., H.264→AV1, WAV→FLAC) safely.

## Architecture
1. **Work queue**: Use SQS or Pub/Sub to fan out assets with metadata (source path, target format, priority).
2. **Workers**: Containerized FFmpeg 6.x or GStreamer pods with hardware acceleration (NVIDIA NVENC, Intel QSV) where available.
3. **Profiles**: Store encoding recipes in Git (`profiles/av1.json`) with bitrate ladder, color space, audio codec.
4. **Storage**: Write outputs to staging bucket, run QC, then promote to distribution bucket.

## Workflow
- Validate input with `ffprobe` to ensure expected codecs.
- Execute FFmpeg: `ffmpeg -i input.mp4 -c:v libaom-av1 -cpu-used 4 -b:v 2500k -c:a libopus output.mkv`.
- Generate thumbnails/waveforms for QA.
- Run automated quality analysis (Netflix VMAF, waveform diff) and compare to thresholds.
- Update asset manifest with new rendition details.

## Reliability
- Implement idempotent jobs keyed by asset hash + recipe.
- Use CloudWatch/Grafana dashboards for queue depth, transcoder CPU/GPU usage, failure rate.
- Auto-retry transient failures; escalate after 3 attempts.

## Compliance
- Preserve masters; never delete source until QA signs off.
- Store command logs and parameter sets for reproducibility (SLSA build-style attestations).

References
- FFmpeg docs: https://ffmpeg.org/ffmpeg.html
- Netflix VMAF: https://github.com/Netflix/vmaf
- AWS MediaConvert best practices: https://docs.aws.amazon.com/mediaconvert/latest/ug/best-practices.html
