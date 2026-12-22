# Contributing to eco.ai 🌱

Thanks for helping eco.ai grow! eco.ai is founded by **Ahmed A Hakami**
and built in the Middle East: *Smarter AI. Less energy. One ecosystem.*

> Note: the project license is still being decided (see `LICENSE`).
> Until it is chosen, please open an issue to discuss before sending
> large contributions.

## Ground rules

- Be kind. No harassment, no spam, no brainrot. 🧠🌱
- Keep it eco: prefer small, fast, offline-friendly solutions.
- Never commit secrets, certificates, keys, or personal data.
- Original work only — don't copy other companies' branding, UI, or text.

## Development setup

```bash
npm install
npm run dev        # Tauri dev mode
```

- macOS DMG: `npm run build:app && npm run build:dmg` (Mac required)
- Windows EXE: `npm run build:app && npm run build:exe` (Windows required)
- CI builds both — see `.github/workflows/build-installers.yml`.

## Making a change

1. Open an issue describing the bug or idea first (for anything big).
2. Fork, branch (`feat/...` or `fix/...`), and keep changes focused.
3. Test on your platform; say in the PR what you tested.
4. Open a pull request with a clear title and description.

## Releases

Maintainers tag `vX.Y.Z`; GitHub Actions then builds the `.dmg` and
`.exe` and attaches them to a GitHub Release. Signing/notarization
steps live in `docs/SIGNING.md`.
