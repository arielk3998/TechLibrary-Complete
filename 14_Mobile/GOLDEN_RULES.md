# Mobile Golden Rules

1. **Design for offline-first.** Every network call requires a retry/fallback plan and user feedback.
2. **Respect platform guidelines.** Align with Apple HIG/Material Design before custom theming to avoid rejection.
3. **Secure local storage.** Use Keychain/Keystore for secrets; never leave tokens in plain-text preferences.
4. **Minimize battery/CPU usage.** Batch background work, honor OS power modes, and measure frame pacing.
5. **Ship reproducible builds.** Automate app signing, provisioning profiles, and build numbers via CI.
6. **Accessibility is non-negotiable.** Support dynamic type, VoiceOver/TalkBack, contrast, and focus order.
7. **Crash-free goals drive releases.** Block launches if crash rate exceeds SLA or ANR > threshold.
8. **Privacy-first analytics.** Collect the minimum, display consent prompts, and document retention.
