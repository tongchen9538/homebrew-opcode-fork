# homebrew-opcode-fork

Homebrew tap for [opcode-fork](https://github.com/tongchen9538/opcode-fork) — a Tauri+React Claude Code GUI with multi-tab session isolation, bundled ping-island menu-bar/notch sidecar, and an opt-in 8-bit pixel theme.

## Install

```sh
brew install --cask tongchen9538/opcode-fork/opcode-fork
```

That's it. Homebrew strips the macOS quarantine flag automatically (and the postflight hook re-strips on the .app for safety), so opcode launches on first click without the right-click → Open dance even though the app isn't signed with an Apple Developer ID.

## Update

```sh
brew upgrade --cask opcode-fork
```

## Uninstall

```sh
brew uninstall --cask opcode-fork
brew untap tongchen9538/opcode-fork    # optional
```

To also wipe app caches/preferences:
```sh
brew uninstall --cask --zap opcode-fork
```

## Notes

- The .dmg is unsigned (no Apple Developer ID). Source is open at the upstream repo.
- Bundled Ping Island.app retains its original notarized signature from upstream erha19/ping-island (Apache-2.0).
- Tested on macOS 15 (Sequoia) on Intel x64. Apple Silicon build coming later.
