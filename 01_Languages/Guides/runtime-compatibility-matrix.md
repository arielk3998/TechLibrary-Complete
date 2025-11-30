# Runtime Compatibility Matrix

Track supported OS/architecture combinations per language runtime/interpreter.

| Language | Runtime | OS | Arch | Status | Notes |
| --- | --- | --- | --- | --- | --- |
| Java | Temurin 21 | Linux, Windows | x86_64, arm64 | Supported | Use container images `eclipse-temurin:21-jre` |
| Python | CPython 3.12 | Linux, Windows | x86_64, arm64 | Supported | arm64 requires `manylinux_2_28` wheels |
| Node.js | 20 LTS | Linux, Windows | x86_64, arm64 | Supported | macOS builds allowed only for tooling |
| Go | 1.22 | Linux | x86_64, arm64 | Supported | Enable `GODEBUG` race detection in staging |
| .NET | 8.0 LTS | Linux, Windows | x86_64 | Supported | arm64 pending perf validation |
| Rust | 1.75 | Linux | x86_64, arm64 | Supported | Tier-2 platforms tracked in rustup manifest |

## Usage
- Attach this matrix to service runbooks so teams deploy to tested combinations only.
- Update after every lifecycle review; automation alerts when `Status != Supported` for active workloads.
