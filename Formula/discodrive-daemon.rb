class DiscodriveDaemon < Formula
  desc "Headless sync daemon for the DiscoDrive personal cloud"
  homepage "https://github.com/discodrive-cloud/discodrive-apps"
  version "0.1.9"
  license "PolyForm-Noncommercial-1.0.0"

  depends_on :linux

  on_arm do
    url "https://github.com/discodrive-cloud/discodrive-apps/releases/download/v0.1.9/discodrive-daemon-linux-arm64.tar.gz"
    sha256 "dc7a66ed787459ae635afc63d46c96baabbc4d289adf5b63ad2e6c1c431da368"
  end
  on_intel do
    url "https://github.com/discodrive-cloud/discodrive-apps/releases/download/v0.1.9/discodrive-daemon-linux-amd64.tar.gz"
    sha256 "e2ec5f12b268a92c7c69a8ae833b562b3db29fe91a85b7e92787a0e9cd23b354"
  end

  def install
    bin.install "discodrive"
  end

  def caveats
    <<~EOS
      Pair with your DiscoDrive server first:
        discodrive pair --server https://your-server.example
      Then run it in the foreground with `discodrive run`, or install it
      as a login service with `discodrive install`.
    EOS
  end

  test do
    output = shell_output("#{bin}/discodrive 2>&1", 2)
    assert_match "pair|run", output
  end
end
