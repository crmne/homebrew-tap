class Takt < Formula
  desc "Agent-native job scheduler for your software factory"
  homepage "https://takt.now"
  version "0.4.2"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.4.2/takt_0.4.2_darwin_arm64.tar.gz"
      sha256 "035348dd80b2d7d7ad507aeb7eea642c996a10f70c9b245fc11ef684d7fd938e"
    else
      url "https://github.com/crmne/takt/releases/download/v0.4.2/takt_0.4.2_darwin_amd64.tar.gz"
      sha256 "73cfc11e82b0d7a2d75fe61ec985cc5bb0bd4ad3185f42f67d91aaa57b6227bb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.4.2/takt_0.4.2_linux_arm64.tar.gz"
      sha256 "342bbfadfe6cd585a9f8b5544053bd49fc6675c5d7271b5950c4ded6abbb7306"
    else
      url "https://github.com/crmne/takt/releases/download/v0.4.2/takt_0.4.2_linux_amd64.tar.gz"
      sha256 "2a3eb9c1b91fb97cadfb3084061bc6b1790d29568292c287aba60d530d1614af"
    end
  end

  def install
    bin.install "takt"
  end

  test do
    assert_match "takt:", shell_output("#{bin}/takt --help")
  end
end
