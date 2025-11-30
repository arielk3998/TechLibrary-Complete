# Standards Golden Rules

1. **Source truth first** – mirror primary specifications (RFCs, ISO, vendor manuals) without rewording; add commentary in adjacent `_notes` files to keep provenance clear.
2. **Version pinning** – every standard must state the revision/date and link to the change log so automation can detect drifts.
3. **Automation or it did not happen** – no standard is "approved" unless lint configs, CI checks, or templates enforce it; document enforcement hooks in the resource metadata.
4. **Exceptions expire** – waivers for style or protocol deviations must cite an owner and expiry date inside the exception register.
5. **Accessibility + security baked in** – any new standard must document how it upholds accessibility (WCAG) and secure coding requirements before rollout.
