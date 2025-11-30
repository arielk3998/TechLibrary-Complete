# Tauri Supply Chain Guardrails

1. **Cargo Lock Discipline** – Freeze `Cargo.lock` via Dependabot weekly PRs; block merges if the lockfile drifts from the SBOM snapshot.
2. **NPM Frontend Pinning** – Mirror npm dependencies via Verdaccio and pin package integrity hashes.
3. **Rust Analyzer Policies** – Enable `deny(warnings)` and `#![forbid(unsafe_code)]` in `src-tauri/src/main.rs`; document justified unsafe blocks separately.
4. **Plugin Vetting** – Only enable Tauri plugins listed in `Guides/desktop-dependency-governance.md`; each plugin needs an owner and update cadence.
5. **Binary Transparency** – Sign the `src-tauri` binaries and publish the build provenance statement (SLSA level 2+) alongside release notes.
6. **Secrets Handling** – Route all secrets through the OS keychain APIs (Keychain, Credential Locker, libsecret); never bake them into the Rust bundle.
