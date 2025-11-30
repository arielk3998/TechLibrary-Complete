# Desktop Dependency Governance

| Layer | Allowed Sources | Update Cadence | Owner |
| --- | --- | --- | --- |
| Electron runtime | GitHub releases mirrored to Artifactory | Quarterly, or within 48h for security patches | Desktop Platform Team |
| Tauri CLI/plugins | crates.io + internal mirror | Monthly | Rust Guild |
| Native modules (C/C++) | Internal repos + vetted third-party libs | Quarterly rebuild | Native Systems Team |
| Node packages | Verdaccio mirror (signed tarballs) | Weekly | Frontend Platform |

## Policies
- Every dependency bump requires a signed SBOM diff stored in `_META/reports/desktop/sbom/`.
- Use `oss-review-toolkit` to scan license deltas and feed alerts to Legal.
- Ban transitive optional dependencies (e.g., `node-pty` extras) unless they pass security review.
