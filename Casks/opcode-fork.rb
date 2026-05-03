cask "opcode-fork" do
  version "0.2.1-fork"
  sha256 "f7416b5267f3a2134fc19cca3bbf1f8f210e3cda2005af7f3dd966697a33b9ab"

  url "https://github.com/tongchen9538/opcode-fork/releases/download/v#{version}/opcode_0.2.1_x64_fixed.dmg"
  name "opcode-fork"
  desc "Tauri+React Claude Code GUI: multi-tab isolation, ping-island sidecar, pixel theme"
  homepage "https://github.com/tongchen9538/opcode-fork"

  # The .app inside the .dmg
  app "opcode.app"

  # Strip macOS quarantine xattr so unsigned .app launches without
  # the right-click-Open dance.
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
