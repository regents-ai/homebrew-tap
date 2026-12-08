# Regents Labs Homebrew Tap

Official Homebrew Cask tap for Regents Labs macOS apps.

## Install or Upgrade Regents Cloak (`0.9.3 Beta`)

```sh
brew install --cask regents-ai/tap/regents-cloak
```

To upgrade an existing install:

```sh
brew upgrade --cask regents-ai/tap/regents-cloak
```

This installs signed, Apple-notarized `/Applications/Cloak.app` (~73 MB DMG, Apple Silicon, macOS 26+) and links the bundled `cloak` CLI onto your `PATH`. Heavy optional runtimes (`vmlx` Apple Silicon MLX engine, `linux_vm` Sealed Linux MicroVM, and Apple-notarized `anon_funds_ppv2` Privacy Pools v2 runtime) download on demand inside Cloak with SHA-256 verification.

### Verify Installation

```sh
codesign -dvv --strict "/Applications/Cloak.app"
spctl --assess --type execute -vv "/Applications/Cloak.app"
cloak verify-release
```

### Links

- Website: https://regents.sh/cloak
- Changelog: https://regents.sh/changelog/cloak
- Guides (Privacy Pools v2 over Tor): https://regents.sh/cloak/guides
- Claude Code & CloakDoor Quickstart: https://regents.sh/docs/cloak/claude-code
- Reference Docs: https://regents.sh/docs/cloak/reference
- Source & Releases (macOS, Windows, Linux): https://github.com/regents-ai/cloak
