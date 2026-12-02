## brew-browser / Brew Browser native — next release (staging)

Staged for the next signed + notarized release. Tauri remains the macOS 13+ /
Linux build; native remains the macOS 26 SwiftUI build. Version numbers are
assigned when the release is cut.

> **Staging file.** Add notes here as changes land; rename to
> `docs/release-notes/<version>.md` when the next version is cut.

## What's new

- **Restyled app icon (both builds).** Updated the layered `AppIcon.icon` master (`icon-lab` `2026-11-28-0105` restyle) with native light, dark, clear, and tinted specializations across `Assets.car`, macOS `.icns`, and cross-platform Tauri fallbacks; retired the cobalt alternate.
- **Themed app icon in the Tauri About dialog.** Replaced the placeholder `🍺` mark in `AboutModal` with the `72×72` app icon, switching automatically with Light/Dark appearance to match the native SwiftUI About view.
- **Suite-aligned landing page.** Updated `landing/` icons, favicons, manifest, and Open Graph social card to the new icon and aligned the page design, `#e7090a` accent, and appearance toggle with the rest of the app suite.
