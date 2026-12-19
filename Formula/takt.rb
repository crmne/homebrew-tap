class Takt < Formula
  desc "Agent-native job scheduler for your software factory"
  homepage "https://takt.now"
  version "0.3.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.3.0/takt_0.3.0_darwin_arm64.tar.gz"
      sha256 "7e87d9eda270525f397088ffd01c811b03d05e70bc3a37ca782baffae9cb48f6"
    else
      url "https://github.com/crmne/takt/releases/download/v0.3.0/takt_0.3.0_darwin_amd64.tar.gz"
      sha256 "3e34c61eb960b50d1499f41d71ae37050385031535be464fa25d3de8c31e3b69"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.3.0/takt_0.3.0_linux_arm64.tar.gz"
      sha256 "3cc1f4cb7df9ac7870e4eca6652377757f81f8ac9cfef0c3683cfdbf13af18ca"
    else
      url "https://github.com/crmne/takt/releases/download/v0.3.0/takt_0.3.0_linux_amd64.tar.gz"
      sha256 "9cf4bb7fc31d3a0872e6eddd157e3dd6d26d623b29f6d6b5c05ede00f79f82e9"
    end
  end

  def install
    bin.install "takt"
  end

  test do
    assert_match "takt:", shell_output("#{bin}/takt --help")
  end
end
