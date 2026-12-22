#!/usr/bin/env bash
# Build the eco.ai macOS .dmg with the classic drag-to-Applications layout.
# Run on macOS after:  npm run build:app
# Result: dist/eco.ai-<version>.dmg
# Opening it shows eco.ai.app + arrow + Applications folder on a park
# background (installer/macos/background.png, 1320x800 retina for a 660x400
# window): dragging the app along the park path to Applications is like
# planting it. macOS then shows "Preparing to copy..." and copies it in.
set -euo pipefail

cd "$(dirname "$0")/.."
VERSION="$(node -p "require('./package.json').version" 2>/dev/null || echo 0.1.0)"
APP_NAME="eco.ai.app"
APP_PATH="src-tauri/target/release/bundle/macos/${APP_NAME}"
# Tauri --no-bundle builds put the .app here on some versions; check both.
if [[ ! -d "$APP_PATH" ]]; then
  APP_PATH="src-tauri/target/release/${APP_NAME}"
fi
if [[ ! -d "$APP_PATH" ]]; then
  echo "ERROR: ${APP_NAME} not found. Run 'npm run build:app' first (on a Mac)." >&2
  exit 1
fi

mkdir -p dist
DMG_PATH="dist/eco.ai-${VERSION}.dmg"
rm -f "$DMG_PATH"

if command -v create-dmg >/dev/null 2>&1; then
  # Preferred: create-dmg gives the polished window (icon positions, arrow,
  # Applications drop link). Install with: brew install create-dmg
  BACKGROUND="installer/macos/background.png"
  create-dmg \
    --volname "eco.ai" \
    --background "$BACKGROUND" \
    --window-pos 200 120 \
    --window-size 660 400 \
    --text-size 14 \
    --icon-size 110 \
    --icon "${APP_NAME}" 170 200 \
    --app-drop-link 490 200 \
    --hide-extension "${APP_NAME}" \
    "$DMG_PATH" \
    "$APP_PATH"
else
  # Fallback: plain hdiutil. Stage the app next to an Applications symlink so
  # users can still drag eco.ai.app onto Applications.
  echo "create-dmg not found; falling back to hdiutil (brew install create-dmg for the polished layout)."
  STAGE="$(mktemp -d)"
  trap 'rm -rf "$STAGE"' EXIT
  cp -R "$APP_PATH" "$STAGE/"
  ln -s /Applications "$STAGE/Applications"
  hdiutil create \
    -volname "eco.ai" \
    -srcfolder "$STAGE" \
    -ov -format UDZO \
    "$DMG_PATH"
fi

echo "Built ${DMG_PATH}"
echo "Unsigned build: sign + notarize before distributing (see docs/SIGNING.md)."
