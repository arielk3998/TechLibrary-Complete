# Mobile Accessibility Guide

**Source of truth:** https://developer.apple.com/accessibility/ and https://developer.android.com/guide/topics/ui/accessibility

## Principles
- Support dynamic type, bold text, and high-contrast modes.
- Ensure all interactive elements have minimum 44x44 pt touch targets.
- Provide descriptive accessibility labels, hints, and traits/roles.
- Maintain logical focus order and announce screen changes.

## Testing workflow
1. Automated linting (Xcode Accessibility Inspector, Android Lint).
2. Screen reader passes: VoiceOver (iOS), TalkBack (Android).
3. Switch control / keyboard-only navigation testing.
4. Color contrast verification (WCAG 2.1 AA), especially for graphs and buttons.

## Checklist
- ✅ No text embedded in images without alt text.
- ✅ Animations respect reduced motion settings.
- ✅ Form validation errors are announced.
- ✅ Live regions use polite announcements for noncritical updates.
