# Written by scripts/brew.sh in https://github.com/happytoolin/agentlog
class Agentlog < Formula
  desc "Permanent archive and lossless context for AI coding agent sessions"
  homepage "https://github.com/happytoolin/agentlog"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/happytoolin/agentlog/releases/download/v0.0.3/agentlog-v0.0.3-darwin-arm64.tar.gz"
      sha256 "d7c7a80f9b62a6dcc3a29020407fc543f00904cb63c455089f28483350b25e40"
    end
    on_intel do
      url "https://github.com/happytoolin/agentlog/releases/download/v0.0.3/agentlog-v0.0.3-darwin-amd64.tar.gz"
      sha256 "94b745deae98b9583da1e5ec847f188462566df189f1986e2be4201612ca4c76"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/happytoolin/agentlog/releases/download/v0.0.3/agentlog-v0.0.3-linux-arm64.tar.gz"
      sha256 "63f69754e23fe0e5fcb76ef990947ef4634969c3d7a9c5995c4bb3f6cb646743"
    end
    on_intel do
      url "https://github.com/happytoolin/agentlog/releases/download/v0.0.3/agentlog-v0.0.3-linux-amd64.tar.gz"
      sha256 "b893c594bb2eebdd25a86ed39129a848b9b36097c96cdc20ce512c3d5eb15bcb"
    end
  end

  def install
    bin.install "agentlog"
  end

  def caveats
    <<~EOS
      To set it up, tell your coding agent:
        Run `agentlog guide` and set up agentlog with me.
      To only give your agents its plugin or skills: agentlog connect
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentlog version")
  end
end
