# Mobile Release Checklist

**Source of truth:** https://developer.apple.com/app-store/submissions/ and https://developer.android.com/distribute/best-practices/launch

## Pre-release
- Freeze strings, assets, and dependencies; tag the release branch.
- Verify provisioning profiles / signing certificates and expiry dates.
- Bump build/version numbers per platform guidelines (CFBundleVersion, versionCode).
- Run full regression across smoke, performance, and accessibility suites.
- Capture release notes, screenshots, privacy nutrition labels, and content ratings.

## Store submissions
- Validate bundle identifiers, package names, and entitlement lists.
- Upload dSYM/Proguard mapping files for crash symbolication.
- Complete app privacy questionnaire and export compliance fields.
- Stage phased release/rollout percentages and country availability.

## Post-release monitoring
- Track crash-free sessions, ANR rate, and store review sentiment for first 48h.
- Keep hotfix lane ready (fastlane lane, Bitrise pipeline, etc.).
- Communicate rollout status to stakeholders and update status page.
