class Takt < Formula
  desc "Agent-native job scheduler for your software factory"
  homepage "https://takt.now"
  version "0.4.4"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.4.4/takt_0.4.4_darwin_arm64.tar.gz"
      sha256 "82da7a561aaf72ac15c0d5ba8175ac19b3af45f71a7e256012198afe9eedb703"
    else
      url "https://github.com/crmne/takt/releases/download/v0.4.4/takt_0.4.4_darwin_amd64.tar.gz"
      sha256 "268f3ded2ccbcc6f0d8c99c7f15f66bf9857bfa68e19c4f50317d40ebef578f7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.4.4/takt_0.4.4_linux_arm64.tar.gz"
      sha256 "df89d83ddddc039bc46acf91fde6ca9a8d14da687733d12a463913e98630bcea"
    else
      url "https://github.com/crmne/takt/releases/download/v0.4.4/takt_0.4.4_linux_amd64.tar.gz"
      sha256 "a77eb4613853601700f331aea947b6317b16eeab744141133852640c2ad11e83"
    end
  end

  def install
    bin.install "takt"
  end

  test do
    assert_match "takt:", shell_output("#{bin}/takt --help")
  end
end
