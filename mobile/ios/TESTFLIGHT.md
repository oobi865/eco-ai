# eco.ai on TestFlight — Mac steps for Ahmad 🍎

Honest status: TestFlight upload **cannot** be done from Layla's Linux machine. It needs your Mac + Xcode + your Apple Developer account. The iOS source here is ready for that.

## What you need
- Your Mac with **Xcode** (free, Mac App Store)
- **Apple Developer Program**: $99/year at developer.apple.com (needed for TestFlight; a free Apple ID only runs on your own iPhone for 7 days)
- An iPhone (optional, for testing)

## Steps on your Mac
1. Download/clone this repo: `git clone https://github.com/oobi865/eco-ai` (mobile/ios is in it) — or copy the `eco-ai-mobile/ios` folder.
2. Open Xcode → File → New → Project → iOS App, name **EcoAI**, bundle ID `com.ahmedhakami.ecoai`, SwiftUI. Replace the generated Swift files with `EcoAI/EcoAIApp.swift` + `ContentView.swift`, add `Assets.xcassets` (Leafy icon) and `park.png`. (Or install XcodeGen and run `xcodegen` using `project.yml`.)
3. Select the EcoAI target → Signing & Capabilities → tick **Automatically manage signing** → Team: your Apple Developer team.
4. Run on your iPhone/simulator first (▶) to check Leafy appears.
5. In App Store Connect (appstoreconnect.apple.com) → My Apps → + → New App: name **eco.ai**, bundle ID `com.ahmedhakami.ecoai`, SKU `ecoai-001`.
6. Back in Xcode: Product → Destination → **Any iOS Device (arm64)**, then Product → **Archive**.
7. Organizer opens → **Distribute App** → App Store Connect → Upload. Keep automatic signing.
8. Wait ~10-30 min for processing, then App Store Connect → your app → **TestFlight** tab → add yourself as internal tester → install the **TestFlight** app on iPhone → accept invite → eco.ai installs. 🎉
9. For friends: TestFlight → External Testing → create group → public link (first external build needs a quick Beta App Review).

## Fastlane alternative
`gem install fastlane`, fill `fastlane/Appfile` (Apple ID + team ID), then `fastlane beta` builds + uploads.

## Also on your Mac: proper DMG
Your Mac can build the polished signed-style DMG: clone the repo, `brew install create-dmg`, run `scripts/build-macos-dmg.sh` (park background included).

Caveats: placeholder UI, bundle ID/name not trademark-cleared, version 0.1.0 build 1 — bump build number for each TestFlight upload.
