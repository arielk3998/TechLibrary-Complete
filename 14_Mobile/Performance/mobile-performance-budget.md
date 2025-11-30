# Mobile Performance Budget

**Source of truth:** https://developer.android.com/topic/performance and https://developer.apple.com/videos/play/wwdc2023/10110/

## Core targets
- Time to interactive < 2s on mid-tier devices (A13, Snapdragon 765).
- Frame pacing: 99th percentile frame time < 16ms for 60fps UIs.
- App startup: cold < 3s, warm < 1s, resume < 500ms.
- Binary size budgets (base APK/IPA, asset packs) with per-feature limits.

## Process
1. Define budgets per feature area and enforce during design reviews.
2. Instrument metrics with Firebase Performance, Xcode Metrics, or custom probes.
3. Block merges if regressions exceed SLA; require regression plans.
4. Track memory usage, battery drain, and network throughput alongside FPS.

## Tooling
- Android: `adb shell am start -W`, `systrace`, `perfetto`, `FrameMetricsAggregator`.
- iOS: Instruments (Time Profiler, Energy Log, Network), MetricKit payloads.
- Cross-platform: React Native/Flutter performance overlays, Detox/Flutter Driver for scripted runs.
