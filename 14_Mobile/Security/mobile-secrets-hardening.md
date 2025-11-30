# Mobile Secrets Hardening

**Source of truth:** https://developer.apple.com/documentation/security and https://developer.android.com/topic/security/best-practices

## Principles
- Keep API keys, tokens, and certificates out of the app bundle whenever possible.
- Use per-user, short-lived credentials fetched after device attestation.
- Obfuscate code/strings but never treat it as core security.

## Implementation
- iOS: Store secrets in Keychain with `kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly`.
- Android: Store in EncryptedSharedPreferences or Room + hardware-backed keystore.
- Use secure bootstrapping (DeviceCheck/Play Integrity) before provisioning secrets.
- Rotate keys server-side and enforce app version minimums via feature flags.

## Testing & monitoring
- Perform static and dynamic analysis (MobSF, Objection, Frida) on release builds.
- Monitor for leaked API keys using GitHub secret scanning and app store teardown tests.
- Record audit logs for secret access and distribution events.
