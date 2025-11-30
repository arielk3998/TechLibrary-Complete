# Accessibility Testing Toolkit

**Source of truth:** https://www.w3.org/WAI/test-evaluate/

## Layers
- **Automated scans:** axe, Pa11y, Lighthouse for quick coverage (~30%).
- **Assistive tech passes:** Screen readers (NVDA/JAWS/VoiceOver), keyboard-only, high-contrast.
- **Manual heuristics:** Color contrast, focus order, semantic structure.

## Workflow
1. Define WCAG 2.2 AA controls relevant to the feature.
2. Run automated scanners in CI; fail on critical violations.
3. Schedule manual AT sweeps before release milestones.
4. Log defects with rule references + remediation tips.

## Reporting
- Track conformance debt backlog and due dates.
- Provide reproduction steps, environment, assistive tech used.
- Share video/gif evidence for complex gestures.
