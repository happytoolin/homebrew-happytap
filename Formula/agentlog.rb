# Written by scripts/brew.sh in https://github.com/happytoolin/agentlog
class Agentlog < Formula
  desc "Permanent archive and lossless context for AI coding agent sessions"
  homepage "https://github.com/happytoolin/agentlog"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/happytoolin/agentlog/releases/download/v0.0.1/agentlog-v0.0.1-darwin-arm64.tar.gz"
      sha256 "99b8a7ae21401e3e8185e69a71f24db456b050b9e860fed79fc557df5ca7f849"
    end
    on_intel do
      url "https://github.com/happytoolin/agentlog/releases/download/v0.0.1/agentlog-v0.0.1-darwin-amd64.tar.gz"
      sha256 "9058217dec65880dc7649b3ddeaf6e48ad2abd3f61ed6ac617c602dcd4e8f12d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/happytoolin/agentlog/releases/download/v0.0.1/agentlog-v0.0.1-linux-arm64.tar.gz"
      sha256 "50a1d6a9a5cf95937cc0250b3ac8545ee19edb746afccb5722867de5f22e41a5"
    end
    on_intel do
      url "https://github.com/happytoolin/agentlog/releases/download/v0.0.1/agentlog-v0.0.1-linux-amd64.tar.gz"
      sha256 "964d00ba2804f93c7c37c57e9e7e0ff327ac150e0f1852f28cc65a087eb31d06"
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
