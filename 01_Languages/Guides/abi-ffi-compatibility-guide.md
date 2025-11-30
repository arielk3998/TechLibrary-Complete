# ABI / FFI Compatibility Guide

Safely bridge languages and runtimes by documenting contracts up front.

## Inventory
- Record calling convention, struct packing, alignment, and error handling semantics.
- Track compiler flags that affect ABI (e.g., `-fno-exceptions`, `rustc -C panic=abort`).

## Checklist
1. Define ownership of buffers and lifetime expectations.
2. Wrap unsafe boundaries with thin adapters (Rust `extern "C"` module, C++/CLI, JNI) and write fuzz tests.
3. Pin toolchain versions; mixing MSVC and MinGW libs without explicit shims is unsupported.
4. Document thread requirements (which side initializes runtime, e.g., Python GIL or JVM attach/detach).

## Validation
- Run ABI compliance checker (`abi-compliance-checker`, `cbindgen --verify`) on every release.
- Capture sample traces showing marshalling/unmarshalling for critical paths.
