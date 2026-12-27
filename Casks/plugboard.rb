# Written by scripts/brew.sh in https://github.com/happytoolin/plugboard
cask "plugboard" do
  version "0.1.0-alpha.1"
  sha256 "cab4c9563279afdff12091649fdc528b0d656e54a92e0a8707c51394316ac597"

  url "https://github.com/happytoolin/plugboard/releases/download/v#{version}/Plugboard-#{version}.zip"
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
