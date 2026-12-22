# eco.ai Desktop Installers — Starter Code 🌱

Real starter code for building **eco.ai / e.ai** as a desktop app:

- **macOS:** `.dmg` — open it and you land in a little **park** 🌳
  (`installer/macos/background.png`): drag **eco.ai.app** along the park
  path, following the arrow, into **Applications** — like planting the app.
  Then macOS shows *“Preparing to copy…”* while it copies. Eject the DMG,
  launch from Applications.
- **Windows:** `.exe` — an NSIS installer wizard (Next → Install → Finish)
  with the **same park theme** 🌳: park side image on Welcome/Finish
  (`installer/windows/welcome.bmp`, 164×314) and a park header strip
  (`installer/windows/header.bmp`, 150×57), plus Start Menu / Desktop
  shortcuts and an uninstaller.

> **Honest status:** Starter build, not a finished product. On 2026-12-22
> both installers were actually built on Linux and verified:
> `dist/eco.ai-0.1.0-setup.exe` (266 KB, real NSIS PE32 installer with park
> welcome/header bitmaps, packaging a Leafy placeholder app) and
> `dist/eco.ai-0.1.0.dmg` (2.2 MB, Linux-built HFS+/ISO disk image with
> eco.ai.app placeholder bundle, Applications symlink and park background).
> Neither is signed/notarized; the DMG is not an Apple UDIF image, so the
> proper drag-to-Applications DMG still needs macOS
> (`scripts/build-macos-dmg.sh`) or the GitHub Actions macOS job. The app
> payload is a placeholder until the Tauri app is built.
> The eco.ai names/domains are not verified as owned or trademark-cleared.
> Do not distribute installers publicly until the app is real, the name is
> cleared, and signing is done (see `docs/SIGNING.md`).

## Why Tauri (and the Electron fallback)

**Tauri** is the default here because it fits eco.ai's story: a small binary,
low RAM use (e.ram-friendly 🐏), and it uses the operating system's built-in
webview instead of shipping a whole browser.

**Electron fallback:** if a future feature needs Chromium exactly, or the team
knows Electron better, keep the same `src/` web UI and swap the shell:
`electron`, `electron-builder` with `dmg` target on macOS and `nsis` target
on Windows. The installer scripts and signing notes in this folder still
apply conceptually; only the app-build step changes.

## What's in here

```text
eco-ai-desktop-installers/
├── README.md                  ← you are here
├── package.json               ← npm scripts (tauri dev/build, installers)
├── src/
│   └── index.html             ← Leafy placeholder web UI (offline-friendly)
├── src-tauri/
│   ├── Cargo.toml             ← Rust app crate
│   ├── build.rs
│   ├── tauri.conf.json        ← app name, identifier, bundle targets
│   └── src/main.rs            ← minimal Tauri entry point
├── scripts/
│   ├── build-macos-dmg.sh     ← create-dmg / hdiutil, drag-to-Applications
│   └── build-windows-exe.ps1  ← runs NSIS (makensis) on Windows
├── installer/macos/
│   └── background.png         ← park DMG background (1320×800, drag path)
├── installer/windows/
│   ├── eco-ai.nsi             ← NSIS installer definition (park theme)
│   ├── welcome.bmp            ← park Welcome/Finish side image 164×314
│   └── header.bmp             ← park wizard header strip 150×57
├── docs/
│   └── SIGNING.md             ← Apple Developer ID + Windows code signing
└── .github/workflows/
    └── build-installers.yml   ← CI: .dmg on macOS, .exe on Windows
```

## Prerequisites

| Tool | macOS DMG | Windows EXE |
|---|---|---|
| Node.js 20+ and npm | ✅ | ✅ |
| Rust (via rustup) | ✅ | ✅ |
| Xcode Command Line Tools | ✅ | — |
| Microsoft C++ Build Tools + WebView2 | — | ✅ |
| `create-dmg` (`brew install create-dmg`) | recommended | — |
| NSIS (`winget install NSIS.NSIS`) | — | ✅ for the manual script |

A `.dmg` can only be properly built on macOS, and a Windows `.exe` installer
is built on Windows. That is exactly what the GitHub Actions workflow does:
one `macos-latest` job and one `windows-latest` job.

## Quick start (local dev)

```bash
cd eco-ai-desktop-installers
npm install
npm run dev        # runs the Tauri app in dev mode
```

## Build the macOS DMG (on a Mac)

```bash
npm run build:app          # builds eco.ai.app via Tauri
npm run build:dmg          # wraps it in a drag-to-Applications .dmg
# → dist/eco.ai-0.1.0.dmg
```

Open the `.dmg`: a park background, eco.ai.app on the left, an arrow along
the path, **Applications** on the right, and “Drag eco.ai to Applications”
at the top. Why a park? eco.ai is the eco-friendly AI — calm, green, and
the drag feels like planting Leafy in its new home instead of installing
boring software. Drag the app onto Applications — macOS shows
*“Preparing to copy…”*, copies it, and then you eject the DMG and launch
eco.ai from Applications.

## Build the Windows EXE (on Windows)

```powershell
npm run build:app          # builds eco-ai.exe via Tauri
npm run build:exe          # wraps it in an NSIS installer
# → dist\eco.ai-0.1.0-setup.exe
```

## Build both in CI (no Mac/Windows machine needed)

Copy this folder to a GitHub repo root (so `.github/workflows/` sits at the
repo root), then push or run the **Build installers** workflow manually.
It uploads two artifacts: `eco-ai-macos-dmg` and `eco-ai-windows-exe`.
CI builds are **unsigned** until the signing secrets in `docs/SIGNING.md`
are added.

## Before any public release

1. Clear the name/domain/trademark (eco.ai / e.ai are not verified as owned).
2. Replace the placeholder app identifier in `src-tauri/tauri.conf.json`.
3. Add real app icons (Tauri expects `src-tauri/icons/`; generate with
   `npm run tauri icon path/to/leafy.png`).
4. Sign + notarize on macOS, code-sign on Windows (`docs/SIGNING.md`).
5. Test on a clean Mac and a clean Windows PC.

*Smarter AI. Less energy. One ecosystem.* 🌱
*Founded by Ahmed A Hakami.*
