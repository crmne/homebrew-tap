class Takt < Formula
  desc "Agent-native job scheduler for your software factory"
  homepage "https://takt.now"
  version "0.4.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.4.0/takt_0.4.0_darwin_arm64.tar.gz"
      sha256 "bc3518168654538bab5a045a4bdea9ee6684c9a791ae60715bde2b5d518300f3"
    else
      url "https://github.com/crmne/takt/releases/download/v0.4.0/takt_0.4.0_darwin_amd64.tar.gz"
      sha256 "8794810014436416d7ccf01e9ced0195c60438829f7e8d335b5ce27d8552eaf8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.4.0/takt_0.4.0_linux_arm64.tar.gz"
      sha256 "da0ffc675760b6ef4be60ee2e0ba425997ab92510f0fad9c94a3c90c88860f3f"
    else
      url "https://github.com/crmne/takt/releases/download/v0.4.0/takt_0.4.0_linux_amd64.tar.gz"
      sha256 "88c515aeedc5ec7eac12d58f36ee7662509f442b2c98c292c70eb7f740111554"
    end
  end

  def install
    bin.install "takt"
  end

  test do
    assert_match "takt:", shell_output("#{bin}/takt --help")
  end
end
