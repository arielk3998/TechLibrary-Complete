# Docs Portal Change Control

Use this playbook when altering navigation, theming, or publishing infrastructure.

## Change types
- **Content-only:** New/updated articles. Normal PR workflow.
- **Structural:** Navigation, taxonomy, IA layout, search facets.
- **Platform:** Build system, hosting, CDN, authentication.

## Control gates
1. **Proposal:** Describe change, blast radius, rollback, and telemetry impact.
2. **Review board:** Program lead + IA owner + platform engineer approve/deny.
3. **Testing:** Staging build, link checks, accessibility scan, performance regression tests.
4. **Launch:** Feature flag or blue/green release; monitor metrics for 72 hours.
5. **Post-launch:** Capture metrics deltas, user feedback, and lessons.

## Rollback triggers
- Search zero-result rate > +25%.
- 404/500 errors spike > 5x baseline.
- Accessibility audit fails on critical pages.
- Auth/session issues for >2% of traffic.

## Documentation
- Log each change in `_META/UPDATE_LOG.md` with ID and links to approval artifacts.
- Update `information-architecture-blueprint.md` and site config files.

No structural/platform change ships without this control plane satisfied.
