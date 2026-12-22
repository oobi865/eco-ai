# Security Policy 🔐

eco.ai is an early-stage project by Ahmed A Hakami. It is not yet a
released product, and current builds are unsigned starter builds.

## Reporting a vulnerability

Please do **not** open a public issue for security problems.

Instead, contact the maintainer privately (GitHub private vulnerability
reporting once the repository is public, or the contact listed on the
founder's GitHub profile). Include:

- What you found and where (file, version, or installer)
- Steps to reproduce
- What an attacker could do with it

You should get a reply within a few days. Please give us reasonable time
to fix the issue before disclosing it publicly.

## Scope

- This repository's app shell, installer scripts, and CI workflow
- Official eco.ai installers attached to GitHub Releases

Out of scope: demo websites, third-party services, and social engineering.

## Good practice already in place

- No secrets, certificates, or keys are committed; `.gitignore` blocks
  common signing material.
- Installers will be code-signed (Windows) and signed + notarized
  (macOS) before any public release — see `docs/SIGNING.md`.
- The placeholder UI makes no external network requests.
