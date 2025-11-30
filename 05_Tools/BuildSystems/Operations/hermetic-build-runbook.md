# Hermetic Build Runbook

Follow this procedure to ensure every build step is reproducible and isolated from developer workstations.

## Prerequisites
- Builder image baked from `tools/buildfarm/containers/Dockerfile.hermetic` with only pinned toolchains.
- Remote execution cluster or self-hosted runners configured with `--sandbox_writable_path` pointing to ephemeral storage.
- Access to signing keys stored in HSM or KMS with short-lived tokens.

## Steps
1. **Bootstrap environment**
   - Pull builder image by digest, not tag.
   - Mount only the source checkout, `/tmp`, and an isolated cache volume.
2. **Sync toolchains**
   - Fetch toolchains via Bazel `--toolchain_resolution_debug` or Gradle version catalogs.
   - Verify checksums versus `toolchains.lock`.
3. **Run build with strict flags**
   - Bazel: `--experimental_repository_cache_hardlinks=false --sandbox_debug --remote_download_outputs=all`.
   - Gradle: `--no-daemon --configuration-cache --build-cache --scan`.
4. **Generate provenance**
   - Use `gcloud artifacts attestations sign` or `cosign attest` to bind SBOM + build metadata to the artifact digest.
5. **Store outputs**
   - Upload artifacts to the immutable bucket with write-once retention.
   - Push SBOM + attestation to the registry’s transparency log (Sigstore Rekor).

## Validation
- Rerun the build with `SOURCE_DATE_EPOCH` pinned; diff the resulting artifacts (should match byte-for-byte).
- Periodically sample builds in an air-gapped environment to ensure no hidden network dependencies remain.

## References
- Bazel Reproducible Builds: https://bazel.build/rules/reproducible
- SLSA Build Requirements: https://slsa.dev/spec/v1.0/build
