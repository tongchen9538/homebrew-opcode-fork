# homebrew-opcode-fork

Homebrew tap for [opcode-fork](https://github.com/tongchen9538/opcode-fork) — a Tauri+React Claude Code GUI with multi-tab session isolation, bundled ping-island menu-bar/notch sidecar, and an opt-in 8-bit pixel theme.

## Install

```sh
brew install --cask tongchen9538/opcode-fork/opcode-fork
```

### 中国大陆用户（China mainland mirror）

由于 GitHub Releases 在国内连接不稳，提供两个国内镜像，**任选一个**：

```sh
# 方案 1：gh-proxy.com 中转（公益代理，最快上手）
brew install --cask tongchen9538/opcode-fork/opcode-fork-cn

# 方案 2：Gitee 自有镜像（独立可控，长期最稳）
brew install --cask tongchen9538/opcode-fork/opcode-fork-gitee
```

> 三个 cask 装的是**字节相同**的 .dmg，sha256 一致校验通过。差别只是下载路径走 GitHub / gh-proxy / Gitee。
> 国内默认推荐 `opcode-fork-gitee`，因为 Gitee 是国内备案的代码托管，下载稳定（每次约 5-15 秒装完）。
> `opcode-fork-cn` 走的 `gh-proxy.com` 是第三方公益代理，万一未来挂了，切到 Gitee 版即可。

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
