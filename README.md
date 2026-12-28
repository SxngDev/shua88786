# SHUA EXTERNAL

Native iPhone frontend built with SwiftUI. Visual demo inspired by the supplied reference video.

## Screens
- Home: profile card, interactive demo music player, team cards, shortcuts.
- Patch: animated mode selector and interactive visual toggles.
- Support: app information and compatibility.
- Wallpapers: selectable gradient previews.

## Design
Dark navy background, cyan/blue glow, translucent glass cards, rounded controls and native SwiftUI transitions.

## Build
1. Open this repository on a Mac and create/open an iOS App project in Xcode named SHUA_EXTERNAL.
2. Replace the generated Swift source with `SHUA_EXTERNAL/ContentView.swift` and `SHUA_EXTERNAL/SHUA_EXTERNALApp.swift`.
3. Set iOS Deployment Target to 16.0 or newer and Bundle Identifier to `com.shua.external`.
4. Configure Signing & Capabilities with your Apple development team, then Run on your iPhone.
5. To export an IPA, use Product > Archive > Distribute App.

This repository contains source code, not a signed IPA. Code signing and IPA export require Xcode on macOS.

Patch switches only change their local demo state; they do not modify iOS, games, or other apps.