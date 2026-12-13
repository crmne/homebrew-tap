class Takt < Formula
  desc "Agent-native job scheduler for your software factory"
  homepage "https://takt.now"
  version "0.1.5"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.1.5/takt_0.1.5_darwin_arm64.tar.gz"
      sha256 "ed367a83481b91c1cd9fd9d483bb6b6b56b2228c4d7a177dccc238042f2412d1"
    else
      url "https://github.com/crmne/takt/releases/download/v0.1.5/takt_0.1.5_darwin_amd64.tar.gz"
      sha256 "1c810abcfbf9193a131f0b09ab7671b7ff89c491501048a623a157807317e408"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.1.5/takt_0.1.5_linux_arm64.tar.gz"
      sha256 "20f30f5cc11fcf040195b6e2fcd10eb951d6a50be5589bf038d3de190ab0e4f2"
    else
      url "https://github.com/crmne/takt/releases/download/v0.1.5/takt_0.1.5_linux_amd64.tar.gz"
      sha256 "0aea55790803c2baa98ad19aead77459bd336a8b4f657d9e91a92840d0e0500c"
    end
  end

  def install
    bin.install "takt"
  end

  test do
    assert_match "takt:", shell_output("#{bin}/takt --help")
  end
end
