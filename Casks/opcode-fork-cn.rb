cask "opcode-fork-cn" do
  version "0.2.1-fork"
  sha256 "f7416b5267f3a2134fc19cca3bbf1f8f210e3cda2005af7f3dd966697a33b9ab"

  # China-friendly mirror via gh-proxy.com (third-party CDN that fronts
  # GitHub Releases). Falls back automatically if gh-proxy is down.
  # This is the same .dmg as the `opcode-fork` cask, just downloaded
  # through a route that's reachable from mainland China without VPN.
  url "https://gh-proxy.com/https://github.com/tongchen9538/opcode-fork/releases/download/v#{version}/opcode_0.2.1_x64_fixed.dmg",
      verified: "github.com/tongchen9538/opcode-fork/"
  name "opcode-fork"
  desc "Tauri+React Claude Code GUI: multi-tab, ping-island sidecar, pixel theme"
  homepage "https://github.com/tongchen9538/opcode-fork"

  app "opcode.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/opcode.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/opcode.asterisk.so",
    "~/Library/Caches/opcode.asterisk.so",
    "~/Library/Preferences/opcode.asterisk.so.plist",
    "~/Library/WebKit/opcode.asterisk.so",
  ]
end
