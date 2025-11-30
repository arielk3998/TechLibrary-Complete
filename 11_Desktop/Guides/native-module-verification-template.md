# Native Module Verification Template

**Module name:**

**Source repo / commit:**

**Supported platforms:** (Win x64, macOS ARM64, etc.)

**Build steps:**
1. `cmake -S . -B build -DCMAKE_TOOLCHAIN_FILE=...`
2. `cmake --build build --config Release`
3. `ctest --output-on-failure`

**Security review checklist**
- [ ] Memory sanitizer / AddressSanitizer run
- [ ] Fuzz inputs (list harnesses)
- [ ] Dependency licenses validated

**Binary artifacts**
| Platform | Artifact | Hash | Signing status |
| --- | --- | --- | --- |

**Consumers / IPC contracts**
- List apps/components that load the module and the API surface.

**Expiration**
- Reverify every 90 days or upon dependency change; track tickets in Jira component `DESKTOP-NATIVE`.
