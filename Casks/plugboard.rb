# Written by scripts/brew.sh in https://github.com/happytoolin/plugboard
cask "plugboard" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.0.2"
  sha256 arm:   "5109f4f920fb82a9d8a5860a6a5e0a19ad1eca50ba97678ab1298222ceeabb52",
         intel: "ae6ac64fb70dacc144d54ec37d54eb9e76c2eb10ed7231369e5d57bb2e006071"

  url "https://github.com/happytoolin/plugboard/releases/download/v#{version}/Plugboard-#{version}-#{arch}.dmg"
  name "Plugboard"
  desc "One home for all your MCP servers"
  homepage "https://github.com/happytoolin/plugboard"

  depends_on macos: :sequoia

  app "Plugboard.app"

  # Not notarized yet: without this, macOS refuses to open the app until it is allowed in System Settings.
  postflight_steps do
    run "/usr/bin/xattr", args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Plugboard.app"],
                          must_succeed: false
  end

  uninstall quit: "dev.plugboard.app"

  zap launchctl: "dev.plugboard.daemon",
      delete:    "~/.local/bin/plug",
      trash:     [
        "~/.config/plugboard",
        "~/Library/Application Support/Plugboard",
        "~/Library/Logs/Plugboard",
        "~/Library/Preferences/dev.plugboard.app.plist",
      ]

  caveats <<~EOS
    Plugboard is not notarized by Apple yet, so this cask clears the mark macOS puts on
    downloaded apps. Open Plugboard to finish: it installs the plug command.
  EOS
end
