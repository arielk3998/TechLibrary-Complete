# Cross-Platform Build Matrix

| Target | Toolchain Container | Compiler / SDK | Packaging Output | Signing Authority | CI Lane |
| --- | --- | --- | --- | --- | --- |
| Windows x64 | `ghcr.io/techlibrary/windows-ltsc2022-build:latest` | MSVC 19.x, Windows SDK 10.0.26100 | MSIX + Squirrel | DigiCert EV Code Signing, Azure Timestamp | `desktop-win-release` |
| Windows arm64 | `ghcr.io/techlibrary/windows-arm64-build:latest` | MSVC 19.x ARM, Windows SDK 10.0.26100 | MSIX | DigiCert EV Code Signing | `desktop-win-arm` |
| macOS universal | `ghcr.io/techlibrary/macos-builder:14.5` | Xcode 15.4, Command Line Tools | PKG + DMG | Apple Developer ID Application + Installer certs | `desktop-macos-release` |
| Linux x64 | `ghcr.io/techlibrary/linux-desktop:ubuntu-24.04` | Clang 18, GTK/WebKit runtimes | AppImage + deb | GPG apt repo key | `desktop-linux-release` |

## Usage
1. Pin each toolchain container digest in CI to prevent stealth upgrades.
2. Generate SBOMs per row before requesting signing; store artifacts under `_META/reports/desktop/`.
3. Only merge PRs when all matrix rows pass; partial platform coverage must be tracked as a blocker ticket.
