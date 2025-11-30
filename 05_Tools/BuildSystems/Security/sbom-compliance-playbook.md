# SBOM Compliance Playbook

Every release artifact must ship with a Software Bill of Materials that satisfies customer and regulatory requirements.

## SBOM requirements
- Format: SPDX 2.3 (JSON) + CycloneDX 1.6 (XML) for customers that need both.
- Coverage: All direct + transitive dependencies, toolchain compilers, and container base images.
- Metadata: Build ID, git commit, build runner identity, signing certificate fingerprint.

## Generation workflow
1. **Collect inputs**
   - Bazel: `bazel cquery //... --output=starlark` -> feed into `rules_oss_review_tool`.
   - Gradle: apply `org.cyclonedx.bom` plugin.
   - Node: `pnpm audit --json` + `cyclonedx-npm` for lockfile translation.
2. **Normalize data**
   - Map package URLs to the internal registry naming scheme.
   - Deduplicate dependencies with consistent hashes.
3. **Policy checks**
   - Validate against the disallowed-license list.
   - Flag critical CVEs (CVSS ≥9) as release blockers.
4. **Publish + attest**
   - Store SBOM alongside artifacts in the release bucket.
   - Sign SBOM with `cosign attest --type=spdx` and push to transparency log.
5. **Distribution**
   - Attach SBOM download links to release notes and API responses.

## Escalation matrix
| Issue | Owner | SLA |
| --- | --- | --- |
| Missing SBOM | Build Engineering | 4 hours |
| Invalid signature | Security | 2 hours |
| Policy violation | Compliance | 1 business day |

## References
- SPDX Spec: https://spdx.github.io/spdx-spec/
- CycloneDX: https://cyclonedx.org/docs/1.6
- US Executive Order 14028 SBOM guidance: https://www.ntia.doc.gov/SBOM
