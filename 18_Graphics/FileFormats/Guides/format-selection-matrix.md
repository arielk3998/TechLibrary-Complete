# File Format Selection Matrix

Use this matrix during RFCs to justify image/audio/video/document choices.

| Requirement | Recommended Formats | Notes |
| --- | --- | --- |
| Lossless archival images | TIFF (Baseline), PNG, JPEG XL lossless | ISO/IEC 10918-7 guidance favors JPEG XL for storage efficiency while retaining lossless guarantees. |
| High-quality web images | AVIF, WebP 2, HEIC fallback | AV1-based AVIF (AOMedia) yields 30–50% savings vs. JPEG; keep WebP/HEIC for Safari/legacy. |
| Streaming video (browser) | H.264/AVC + CMAF, AV1 progressive rollout | CMAF (ISO/IEC 23000-19) standardizes fragmented MP4; AV1 (AOMedia) reduces bitrate but needs hardware decode. |
| Structured analytics data | Parquet, ORC | Columnar storage yields compression + predicate pushdown; reference Apache Parquet spec. |
| Accessible documents | PDF/UA, HTML5 + WCAG 2.2 compliance | PDF/UA (ISO 14289) ensures tagged content for screen readers.
| Long-term records | PDF/A-2 or PDF/A-4, BagIt packages | PDF/A ensures embedded fonts/metadata; BagIt (RFC 8493) adds payload manifests. |

## Decision flow
1. Capture SLA: fidelity, latency, storage, accessibility, licensing.
2. Score candidates across fidelity, ecosystem support, tooling maturity, patent encumbrance, accessibility.
3. Record trade-offs + adoption plan in the RFC; link to upstream specs:
   - AVIF: https://aomediacodec.github.io/av1-avif/
   - JPEG XL: https://jpeg.org/jpegxl/
   - Parquet: https://parquet.apache.org/
   - PDF/UA: https://www.iso.org/standard/64599.html
   - BagIt: https://datatracker.ietf.org/doc/html/rfc8493
