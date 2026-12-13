class Takt < Formula
  desc "Agent-native job scheduler for your software factory"
  homepage "https://takt.now"
  version "0.1.6"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.1.6/takt_0.1.6_darwin_arm64.tar.gz"
      sha256 "616322b0d3b9db1bd57b1b9add9f430586108c98b84172c09c8a0cae4b5eb8a1"
    else
      url "https://github.com/crmne/takt/releases/download/v0.1.6/takt_0.1.6_darwin_amd64.tar.gz"
      sha256 "ecafeee9b85dc439e838773056d88348dc6de558bc8c1b632cc879ee2fa208b1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.1.6/takt_0.1.6_linux_arm64.tar.gz"
      sha256 "dcb5e120d2be086bd1a4cd5e631d2093109ef40c76a34340dffd5af5934391eb"
    else
      url "https://github.com/crmne/takt/releases/download/v0.1.6/takt_0.1.6_linux_amd64.tar.gz"
      sha256 "eebaa337c9d073689a523249ac939b25b58179f891745d2d04326fcaed4c365f"
    end
  end

  def install
    bin.install "takt"
  end

  test do
    assert_match "takt:", shell_output("#{bin}/takt --help")
  end
end
