class Takt < Formula
  desc "Agent-native job scheduler for your software factory"
  homepage "https://takt.now"
  version "0.4.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.4.1/takt_0.4.1_darwin_arm64.tar.gz"
      sha256 "18db0e792577ba888fe2e2acab52d421b4c8334438d4e7a9e85bb5d36c8d2661"
    else
      url "https://github.com/crmne/takt/releases/download/v0.4.1/takt_0.4.1_darwin_amd64.tar.gz"
      sha256 "d7893bea68f01f71ace0a532be9a55653b9a5d5ec32d462ed17d506ebaaff8fc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.4.1/takt_0.4.1_linux_arm64.tar.gz"
      sha256 "1d2478854f1d9dd1d20e4c13b1cd2c8205d792515d171a15bd59bdbb7e926af7"
    else
      url "https://github.com/crmne/takt/releases/download/v0.4.1/takt_0.4.1_linux_amd64.tar.gz"
      sha256 "a49afa18e1c93d2f974e93cc4aac69129e84e49479974ac4e92182b5132f26de"
    end
  end

  def install
    bin.install "takt"
  end

  test do
    assert_match "takt:", shell_output("#{bin}/takt --help")
  end
end
