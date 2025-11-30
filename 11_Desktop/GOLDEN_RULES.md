# Desktop Engineering Golden Rules

1. **Treat installers as code** – version, diff, and peer-review every manifest (MSIX, PKG, AppImage, deb) just like application code.
2. **Sign everything twice** – authenticate both binaries and update metadata (RELEASES, appcast feeds, Tauri updater JSON) before distribution.
3. **Fail secure by default** – auto-update, IPC, and protocol handlers must default to opt-out behavior unless policies are explicitly set.
4. **Build cross-platform determinism** – reproducible builds (containerized toolchains + locked dependencies) are mandatory before issuing certificates.
5. **Prove rollback paths** – no release can go out unless rollback bundles are staged, notarized, and tested on all supported OS versions.
6. **Instrument first launch** – crash + telemetry hooks must initialize before the UI finishes loading so regressions are caught within minutes.
7. **Document offline constraints** – capture everything the app needs when disconnected (licenses, caches, keychains) and test it prior to GA.
