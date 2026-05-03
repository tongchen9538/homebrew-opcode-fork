# homebrew-opcode-fork

Homebrew tap for [opcode-fork](https://github.com/tongchen9538/opcode-fork) — a Tauri+React Claude Code GUI with multi-tab session isolation, bundled ping-island menu-bar/notch sidecar, and an opt-in 8-bit pixel theme.

## Install

```sh
brew install --cask tongchen9538/opcode-fork/opcode-fork
```

### 中国大陆用户（China mainland mirror）

由于 GitHub Releases 在国内连接不稳，使用走 `gh-proxy.com` 中转的镜像版（同一个 .dmg，只是下载路径走代理）：

```sh
brew install --cask tongchen9538/opcode-fork/opcode-fork-cn
```

> 国内用户也可以直接装上面的 `opcode-fork`，但下载 24MB 可能要等很久。`-cn` 版本通常 30 秒内装完。
> 备用代理（如果 `gh-proxy.com` 挂了）：把命令里的 cask 改成 `opcode-fork-cn-alt`，或手动从 https://ghproxy.net/https://github.com/tongchen9538/opcode-fork/releases 下载 .dmg 拖到 Applications。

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
