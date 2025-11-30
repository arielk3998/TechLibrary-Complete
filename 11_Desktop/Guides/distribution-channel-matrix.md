# Desktop Distribution Channel Matrix

| Channel | Formats | Update Source | Approval SLA | Notes |
| --- | --- | --- | --- | --- |
| Direct download | MSIX, PKG, AppImage | Own CDN + auto-update service | <1 day | Full control; must host rollback builds. |
| Microsoft Store | MSIX | Microsoft Partner Center | 3–5 days | Requires MSIX packaging with capability review; analytics via Partner Center. |
| Mac App Store | PKG (Xcode archive) | App Store Connect | 2–7 days | Needs sandbox compliance and notarization; receipts validated at runtime. |
| Steam | Custom depots | SteamPipe | <1 day | Benefits from Steam auto-updates but requires Steamworks SDK integration. |
| Linux repos | deb/rpm/Flatpak | apt/yum/Flatpak remotes | 3–10 days | Coordinate with distro maintainers; security updates follow distro policies. |

## Operational Guidance
- Maintain consistent version numbers across channels to simplify telemetry.
- Document channel-specific feature flags (e.g., MAS sandbox limitations) in release notes.
- Update the matrix quarterly as partner SLAs or requirements change.
