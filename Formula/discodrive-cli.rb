class DiscodriveCli < Formula
  desc "DiscoDrive from the terminal and inside your AI assistant (dd-cli, dd-mcp)"
  homepage "https://github.com/discodrive-cloud/discodrive-cli"
  version "0.1.4"
  license "PolyForm-Noncommercial-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/discodrive-cloud/discodrive-cli/releases/download/v0.1.4/discodrive-cli-0.1.4-darwin-arm64.tar.gz"
      sha256 "a41e5c1119ca8e0f9cd58c08b1d18e10231a94172ef745cbd69a06bb23b7cdf8"
    end
    on_intel do
      url "https://github.com/discodrive-cloud/discodrive-cli/releases/download/v0.1.4/discodrive-cli-0.1.4-darwin-amd64.tar.gz"
      sha256 "b5eb1c50d29aee934e1f875dad747466ced0c43ef5f7a1d8a201b9782ceb48ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/discodrive-cloud/discodrive-cli/releases/download/v0.1.4/discodrive-cli-0.1.4-linux-arm64.tar.gz"
      sha256 "4910c5609ba93e930d4cdba7832a000ef591fd613405cb28bc2d7c213014d815"
    end
    on_intel do
      url "https://github.com/discodrive-cloud/discodrive-cli/releases/download/v0.1.4/discodrive-cli-0.1.4-linux-amd64.tar.gz"
      sha256 "453aa68604fd98eb99d0ee7a4f450844d51e5d89d34cbbe5ef04654e058496de"
    end
  end

  def install
    bin.install "dd-cli"
    bin.install "dd-mcp"
  end

  def caveats
    <<~EOS
      Sign in to your DiscoDrive server (this also connects Claude):
        dd-cli login --server https://your-server.example
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dd-cli --version")
    assert_match version.to_s, shell_output("#{bin}/dd-mcp --version")
  end
end
