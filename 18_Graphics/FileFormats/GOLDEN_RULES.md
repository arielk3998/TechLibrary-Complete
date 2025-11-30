# File Formats & Media Golden Rules

1. **Never ingest untrusted media without sanitization.** Run content-disarm filters (ClamAV, ExifTool `-all=`) before the asset is viewable in production tools.
2. **Preserve the highest-fidelity master.** Store lossless or mezzanine masters (TIFF, PCM, ProRes, PDF/A) before creating delivery derivatives.
3. **Always checksum at rest and in transit.** Require SHA256 manifests for every batch and verify before promoting artifacts between tiers.
4. **Document licensing and patent status.** AV1/AVIF vs. HEVC/H.265 decisions impact cost and distribution rights—log the reasoning in the rollout RFC.
5. **Plan for accessibility up front.** Captions, transcripts, and alternative text are part of the asset, not optional add-ons.
6. **Make formats discoverable.** Embed machine-readable metadata (XMP, IPTC, ID3, sidecar JSON) and keep schemas versioned in source control.
7. **Validate backward compatibility.** Any format change requires sample validation on supported clients/browsers plus rollback instructions.
8. **Archive with context.** Packages must include README, manifest, and provenance data so future teams can unpack them without tribal knowledge.
