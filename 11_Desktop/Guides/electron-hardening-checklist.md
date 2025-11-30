# Electron Hardening Checklist

- [ ] Enable `contextIsolation`, `sandbox`, and `worldSafeExecuteJavaScript` in every BrowserWindow.
- [ ] Disable `nodeIntegration` and `enableRemoteModule`; expose APIs via a typed preload bridge with allowlisted channels.
- [ ] Apply strict Content Security Policy covering scripts, workers, and connect sources.
- [ ] Use `session.setPermissionRequestHandler` to deny default permissions (camera/mic/notifications) unless policy-approved.
- [ ] Validate auto-update assets using code-signing + SHA256 verification before applying patches.
- [ ] Instrument crashReporter with company tenant IDs and redact PII before upload.
- [ ] Run ESLint/CodeQL rules ensuring no usage of `eval`, `Function`, or unsanitized `shell.openExternal`.
- [ ] Document every IPC channel (name, payload schema, auth) inside `SystemIntegration/IPC.md`.
