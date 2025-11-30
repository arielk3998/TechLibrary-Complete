# Build System Capability Matrix

This quick-reference compares common build systems when teams need to select or rationalize tooling.

| Capability | Bazel | CMake + Ninja | Gradle | pnpm / npm scripts |
| --- | --- | --- | --- | --- |
| Remote execution | Native via BES/remote workers | Via third-party wrappers (e.g., buildbarn) | Limited (Gradle Enterprise Test Distribution) | Not supported |
| Remote cache | Native (HTTP + gRPC) | DIY cache layers, cmake-file-api | Gradle Build Cache | Artifacts caching via GitHub/Nx |
| Hermetic sandboxing | Yes (per action) | No (delegates to system toolchain) | Partial (Workers API) | No |
| Multi-language support | First-class (C/C++, Go, Java, Python, Rust) | Focused on C/C++; needs toolchain files | Primarily JVM/Kotlin/Android | JavaScript/TypeScript |
| Incrementality | Fine-grained DAG | Configurable; depends on dependency graph fidelity | Task graph incremental build | File-based |
| Reproducibility | Deterministic by default | Depends on generator/toolchain discipline | Requires configuration cache and strict dependency locking | Requires lockfiles + containers |
| IDE integration | Bazel plugins (IntelliJ, VS Code) | Generators for IDE project files | Dedicated toolchains for Android Studio/IntelliJ | Runs through JS tooling |

## Usage
1. Start every build-system decision review with this matrix and annotate the constraints that matter (language mix, remote requirements, policy).
2. Attach deeper evaluation notes—compilers, target platforms, governance—inside the RFC so this matrix stays high-level.
3. Keep downstream references handy:
   - Bazel: https://bazel.build
   - CMake: https://cmake.org/cmake/help/latest/
   - Gradle: https://docs.gradle.org/current/userguide/userguide.html
   - pnpm: https://pnpm.io/motivation
