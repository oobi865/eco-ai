# Signing & Notarization Notes 🔐

Unsigned installers work for testing, but users will see scary warnings —
and some machines will refuse to open them. Sign before any public release.
**Nothing in this repo is signed yet, and no certificates exist yet.**

## macOS: Developer ID + notarization

1. Join the **Apple Developer Program** (paid, yearly) as Ahmed A Hakami /
   the eco.ai business once it is registered.
2. Create a **Developer ID Application** certificate in Xcode / the Apple
   Developer portal. Export it as a `.p12` with a strong password.
3. Sign the app with hardened runtime, then notarize and staple:

   ```bash
   codesign --force --deep --options runtime \
     --sign "Developer ID Application: <Your Name> (<TEAMID>)" \
     "eco.ai.app"
   # Build the DMG (scripts/build-macos-dmg.sh), then:
   xcrun notarytool submit dist/eco.ai-0.1.0.dmg \
     --apple-id "<apple-id>" --team-id "<TEAMID>" \
     --password "<app-specific-password>" --wait
   xcrun stapler staple dist/eco.ai-0.1.0.dmg
   ```

   Tauri can do the signing step itself if `bundle.macOS.signingIdentity`
   is set in `src-tauri/tauri.conf.json`.
4. In GitHub Actions, store the `.p12` (base64), its password, and the
   notarization credentials as **repository secrets** — never commit them.
   Import the certificate into a temporary keychain in the macOS job.

Without this, Gatekeeper tells users the app is from an unidentified
developer and blocks the first launch.

## Windows: code signing

1. Buy an **OV or EV code-signing certificate** from a CA (EV gives instant
   SmartScreen reputation; OV builds reputation over downloads). Certificates
   are issued to a verified person/business — another reason to register the
   business first.
2. Sign both the app exe and the final installer:

   ```powershell
   signtool sign /fd SHA256 /tr http://timestamp.digicert.com /td SHA256 `
     /a dist\eco.ai-0.1.0-setup.exe
   ```

   Always timestamp, so signatures stay valid after the certificate expires.
3. In GitHub Actions, keep the certificate/password in **repository secrets**
   (or use a cloud signing service such as Azure Trusted Signing) and sign
   in the Windows job before uploading the artifact.

Without this, SmartScreen shows “Windows protected your PC” on first run.

## Rules for both platforms

- Never commit certificates, `.p12`/`.pfx` files, passwords, or API keys.
  `.gitignore` already blocks the common file types — keep it that way.
- Sign **after** the final build, and re-sign after any change.
- Test the signed installer on a clean machine before announcing a release.
- Signing proves *who* built it; it does not clear the eco.ai name,
  domain, or trademark. That check comes first.
