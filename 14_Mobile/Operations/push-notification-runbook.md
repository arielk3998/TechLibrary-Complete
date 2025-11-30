# Push Notification Runbook

**Source of truth:** https://firebase.google.com/docs/cloud-messaging and https://developer.apple.com/documentation/usernotifications

## Provisioning
- Maintain APNs keys/certificates and FCM server keys with rotation schedule.
- Map topics/segments to marketing and transactional workflows; document opt-in requirements.
- Store device tokens with platform + app version metadata for targeting.

## Sending pipeline
1. Validate payload size (APNs: 4 KB, FCM: 4 KB data / 2 KB notification) and localization strings.
2. Include category identifiers / actions so notifications integrate with widgets.
3. Respect quiet hours and user notification preferences.
4. Log message IDs, send timestamp, and delivery receipts for audits.

## Monitoring & incident response
- Track delivery success, open rate, and opt-out trends per segment.
- Alert when error codes spike (InvalidProviderToken, MismatchSenderId).
- Provide rollback plan for misfires (cancel campaigns, update remote config, publish apology).
