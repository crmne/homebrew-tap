class Takt < Formula
  desc "Agent-native job scheduler for your software factory"
  homepage "https://takt.now"
  version "0.1.4"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.1.4/takt_0.1.4_darwin_arm64.tar.gz"
      sha256 "16fd934188de3ad9db54a1d5b701a75543a92fb125d83a7251ed0a20ffacb31e"
    else
      url "https://github.com/crmne/takt/releases/download/v0.1.4/takt_0.1.4_darwin_amd64.tar.gz"
      sha256 "09459c96103711d28e7e46027974faa17064aa70e651dcf0bdcbf36b408fb999"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.1.4/takt_0.1.4_linux_arm64.tar.gz"
      sha256 "a520820b9dbd350c911c95d96e511ef198284fb3f37cf58a18a7bf5983863287"
    else
      url "https://github.com/crmne/takt/releases/download/v0.1.4/takt_0.1.4_linux_amd64.tar.gz"
      sha256 "50fea3f86699ce3fb685c567ee4997608552127085026a4cde296be47ffa029c"
    end
  end

  def install
    bin.install "takt"
  end

  test do
    assert_match "takt:", shell_output("#{bin}/takt --help")
  end
end
