class Takt < Formula
  desc "Agent-native job scheduler for your software factory"
  homepage "https://takt.now"
  version "0.1.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.1.0/takt_0.1.0_darwin_arm64.tar.gz"
      sha256 "84dd602df252a9da11570947dbe292311e9a4ebd8c3f83d9b160b2d1b9b0f448"
    else
      url "https://github.com/crmne/takt/releases/download/v0.1.0/takt_0.1.0_darwin_amd64.tar.gz"
      sha256 "cbe00135033b9aeb8634fc018911cb9ca35b33868c02d3c4161987cbf64f67bc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.1.0/takt_0.1.0_linux_arm64.tar.gz"
      sha256 "df78210bd4ac140e3d633b68758c7b21068b824f1e9c171b041f6cf3031b8620"
    else
      url "https://github.com/crmne/takt/releases/download/v0.1.0/takt_0.1.0_linux_amd64.tar.gz"
      sha256 "94c867e753a0159507cc137dd25bed040dfbeedff11252401ccf732c06f8a833"
    end
  end

  def install
    bin.install "takt"
  end

  test do
    assert_match "takt:", shell_output("#{bin}/takt --help")
  end
end
