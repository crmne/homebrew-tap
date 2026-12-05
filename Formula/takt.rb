class Takt < Formula
  desc "Agent-native job scheduler for your software factory"
  homepage "https://takt.now"
  version "0.1.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.1.1/takt_0.1.1_darwin_arm64.tar.gz"
      sha256 "f0c3c529c698a8c1a1562eb60c31f4e46d5dc42bf6927655b74f32daa3e4061d"
    else
      url "https://github.com/crmne/takt/releases/download/v0.1.1/takt_0.1.1_darwin_amd64.tar.gz"
      sha256 "5defa8a0a7d936654421e5031d98bb9658fd8b5dceaa7c8d56656efc44288334"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.1.1/takt_0.1.1_linux_arm64.tar.gz"
      sha256 "b770636131824e4ef131419fb152daf5dbcad42f126715b26bb75eed763eaf51"
    else
      url "https://github.com/crmne/takt/releases/download/v0.1.1/takt_0.1.1_linux_amd64.tar.gz"
      sha256 "11f64329dea0514fe79fc3c7e75c0cd9f4ecfc62c41d67d6bf0f3b9be2688f64"
    end
  end

  def install
    bin.install "takt"
  end

  test do
    assert_match "takt:", shell_output("#{bin}/takt --help")
  end
end
