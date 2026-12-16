class Takt < Formula
  desc "Agent-native job scheduler for your software factory"
  homepage "https://takt.now"
  version "0.2.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.2.0/takt_0.2.0_darwin_arm64.tar.gz"
      sha256 "2293346042e8b468884746b9e47487705218044edb171ceaf56d611ddf75bc65"
    else
      url "https://github.com/crmne/takt/releases/download/v0.2.0/takt_0.2.0_darwin_amd64.tar.gz"
      sha256 "d9165166806be9524b4cfcb6b83a41c8b5737daa82d1a3915979f362091841d3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.2.0/takt_0.2.0_linux_arm64.tar.gz"
      sha256 "8368a3002cab5af930901bd652ff66c673625ed09f74a5145bc158407f73c51b"
    else
      url "https://github.com/crmne/takt/releases/download/v0.2.0/takt_0.2.0_linux_amd64.tar.gz"
      sha256 "ffc6b423273805e8f5ddcc9c4807befd024b83f09ab04a96d9772a970e3c86dd"
    end
  end

  def install
    bin.install "takt"
  end

  test do
    assert_match "takt:", shell_output("#{bin}/takt --help")
  end
end
