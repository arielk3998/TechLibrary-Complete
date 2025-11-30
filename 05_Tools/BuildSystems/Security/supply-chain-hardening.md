# Build Supply-Chain Hardening Guide

Apply these controls to keep build outputs trustworthy.

## Controls
1. **Identity isolation**
   - Separate service accounts for CI, artifact signing, and deployment. Enforce short-lived OIDC tokens.
2. **Two-person review for toolchain changes**
   - Require approvals from Build Engineering and Security before rotating compilers/runtimes.
3. **Immutable infrastructure**
   - Hash-pinned images; builds fail if the image digest drifts from the allowlist.
4. **Signing & attestations**
   - Use Sigstore `cosign` or in-house HSM for signing.
   - Emit SLSA provenance + SPDX SBOM per artifact.
5. **Dependency verification**
   - Mirror upstream repos (npm, Maven, crates.io) into a private registry with policy scanning.
6. **Secrets hygiene**
   - Runners fetch secrets from sealed secrets/parameter store at runtime; nothing baked into images.
7. **Tamper detection**
   - Enable binary transparency (Rekor) and compare digests before deployment.

## Audit checklist
- Run `slsa-verifier` weekly on random build outputs.
- Confirm SBOM publication is >99% successful.
- Ensure build logs are retained and immutable for 180 days.

## References
- SLSA Framework: https://slsa.dev
- Sigstore Documentation: https://docs.sigstore.dev/
- OpenSSF Secure Supply Chain: https://openssf.org
