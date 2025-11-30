# Passkey Rollout Playbook

## Phases
1. **Assessment**: Inventory platforms, browsers, and device binding flows; decide on synced vs device-bound keys.
2. **Pilot**: Enable WebAuthn + FIDO2 for internal admins; gather UX and fallback data.
3. **Gradual GA**: Offer passkeys alongside passwords + MFA, default users with compatible devices, measure adoption.
4. **Password Retirement**: Enforce passkeys for privileged roles, disable SMS OTP, keep hardware key backup.

## Implementation Checklist
- Use resident keys with discoverable credentials where possible.
- Enforce attestation for workforce devices; accept anonymous attestation for consumers.
- Provide account recovery (hardware key escrow, verified device re-registration) documented in runbooks.
- Update threat models for synced passkeys (Apple/Google) vs enterprise-managed keys.
- Instrument RPID/origin validation to prevent phishing proxies.

## Success Metrics
- % of monthly actives with passkeys enabled
- Support ticket volume related to account recovery
- Median authentication time and failure rate post-rollout
- Number of privileged accounts still using legacy MFA
