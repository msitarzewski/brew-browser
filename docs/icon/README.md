# Approved icon

Suite restyle (`icon-lab` release `2026-11-28-0105`). `AppIcon.icon` is the
single layered shipping master with native light, dark, clear, and tinted
specializations. PNG previews are references, not layered source documents.

Run `DEVELOPER_DIR=/Applications/Xcode-beta.app/Contents/Developer bash docs/icon/build-icons.sh`
after editing `AppIcon.icon` (requires npm dependencies and full Xcode), or
import pre-validated exports from `icon-lab/current/brew`.
Tauri packages the compiled `src-tauri/Assets.car` via `bundle.resources` and
selects `AppIcon` via `src-tauri/Info.plist`. PNG/ICO/ICNS remain static
fallbacks (plated macOS squircle for `.icns`; freeform glyph for Linux/Windows
PNG/ICO). Mobile assets under `src-tauri/icons/{ios,android}` are deliberately
unchanged: macOS-masked exports are not mobile masters.

Native builds compile `native/AppIcon.icon`; keep that copy synchronized with
the shipping master here (`icon.json` and `Assets/` must stay byte-identical).
The runtime must not override the packaged icon with an `NSImage`, which would
flatten its system-controlled appearance.

Tauri's About modal (`src/lib/assets/app-icon{,-dark}.png`) and the landing
page (`landing/`) ship paired light and dark renders matching the same master.
