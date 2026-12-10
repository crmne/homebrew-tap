class Takt < Formula
  desc "Agent-native job scheduler for your software factory"
  homepage "https://takt.now"
  version "0.1.3"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.1.3/takt_0.1.3_darwin_arm64.tar.gz"
      sha256 "899a059098016e54cb815ed1fdbc5941c5cb9811faaa1a9a9700984e6367f80f"
    else
      url "https://github.com/crmne/takt/releases/download/v0.1.3/takt_0.1.3_darwin_amd64.tar.gz"
      sha256 "998f0d7c322ea1695bc5665c48de60aeba4465f8bb083cbef23b6113fa631710"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.1.3/takt_0.1.3_linux_arm64.tar.gz"
      sha256 "3f63c7318135589b4e0eaa67bb5a020f963c793d83d4b17b8385428cb9411a30"
    else
      url "https://github.com/crmne/takt/releases/download/v0.1.3/takt_0.1.3_linux_amd64.tar.gz"
      sha256 "3da46f994d4a51b5739429d5fbd48999125b74ffaa90491b4ab2d13b4bae0620"
    end
  end

  def install
    bin.install "takt"
  end

  test do
    assert_match "takt:", shell_output("#{bin}/takt --help")
  end
end
