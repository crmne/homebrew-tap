class Takt < Formula
  desc "Agent-native job scheduler for your software factory"
  homepage "https://takt.now"
  version "0.1.2"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.1.2/takt_0.1.2_darwin_arm64.tar.gz"
      sha256 "9fb5bca33174dcecc168d382a6745457992152b878bd416548936f18180b963e"
    else
      url "https://github.com/crmne/takt/releases/download/v0.1.2/takt_0.1.2_darwin_amd64.tar.gz"
      sha256 "d85083393d1bf49b9462aa14a638aed353982b4271c877285715fc1e16adb927"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.1.2/takt_0.1.2_linux_arm64.tar.gz"
      sha256 "3634df10b84f3042c0e90e30997ba7ef169bee74a16f825c1db589285bfa6a1a"
    else
      url "https://github.com/crmne/takt/releases/download/v0.1.2/takt_0.1.2_linux_amd64.tar.gz"
      sha256 "d97b15527002f89ee3a03a8fbe21c5f528bbf38a2c901986460c01352b81b993"
    end
  end

  def install
    bin.install "takt"
  end

  test do
    assert_match "takt:", shell_output("#{bin}/takt --help")
  end
end
