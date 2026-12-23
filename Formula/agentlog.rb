# Written by scripts/brew.sh in https://github.com/happytoolin/agentlog
class Agentlog < Formula
  desc "Back up AI coding agent sessions and let your agents search them"
  homepage "https://github.com/happytoolin/agentlog"
  version "0.1.0-alpha.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/happytoolin/agentlog/releases/download/v0.1.0-alpha.13/agentlog-v0.1.0-alpha.13-darwin-arm64.tar.gz"
      sha256 "45f5052f4a4cff6dc9b738b571069a4a43901e02b517f03fbc543810b1c3809b"
    end
    on_intel do
      url "https://github.com/happytoolin/agentlog/releases/download/v0.1.0-alpha.13/agentlog-v0.1.0-alpha.13-darwin-amd64.tar.gz"
      sha256 "631c10201f7aba7e00640b150034286a6604255239bf7d1c7697aca8361a0b53"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/happytoolin/agentlog/releases/download/v0.1.0-alpha.13/agentlog-v0.1.0-alpha.13-linux-arm64.tar.gz"
      sha256 "a32bc0a00b1689616f0e9777307aceebbfff3e384ed763733efacdaf9d511c01"
    end
    on_intel do
      url "https://github.com/happytoolin/agentlog/releases/download/v0.1.0-alpha.13/agentlog-v0.1.0-alpha.13-linux-amd64.tar.gz"
      sha256 "9b9d40eed1e51a278d3bdd272b6b57b7ce629a3d132cb3b7cdcb2a8fad59a481"
    end
  end

  def install
    bin.install "agentlog"
  end

  def caveats
    <<~EOS
      To set it up, tell your coding agent:
        Run `agentlog guide` and set up agentlog with me.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentlog version")
  end
end
