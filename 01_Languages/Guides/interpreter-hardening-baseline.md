# Interpreter Hardening Baseline

Baseline security controls for embeddable interpreters (Python, Lua, Ruby, JS engines) when exposed to untrusted code.

## Sandbox knobs
- Disable filesystem/network modules unless explicitly needed.
- Limit recursion depth, memory, and CPU with `resource` module or WASM sandbox.
- Replace default `eval`/`exec` entrypoints with audited whitelists.

## Build settings
- Compile interpreters with stack canaries, RELRO, CET/CFI when supported.
- Ship stripped runtimes for production but keep symbolized builds for debugging.

## Runtime monitoring
- Emit metrics for bytecode execution time, sandbox exits, and policy violations.
- Hook `sys.settrace`/`Debugger` APIs to enforce instruction quotas.

## Incident hooks
- If sandbox escape detected, freeze environment, capture scripts, rotate API keys.
- File follow-up issue to extend test corpus reproducing exploit vector.
