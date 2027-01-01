class Takt < Formula
  desc "Agent-native job scheduler for your software factory"
  homepage "https://takt.now"
  version "0.5.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.5.1/takt_0.5.1_darwin_arm64.tar.gz"
      sha256 "e58dc30e6d769edd1ad00a85566f6eee4c290e1a1094fe013460c0d216302e0f"
    else
      url "https://github.com/crmne/takt/releases/download/v0.5.1/takt_0.5.1_darwin_amd64.tar.gz"
      sha256 "7257689cca2fb934e8f6d0df4e45bc04b54e04c90d2e256623035d44d0cc240d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.5.1/takt_0.5.1_linux_arm64.tar.gz"
      sha256 "a61918afc75eeed3c37b43c7039f532ca35677b893e7735195be44a989191ff8"
    else
      url "https://github.com/crmne/takt/releases/download/v0.5.1/takt_0.5.1_linux_amd64.tar.gz"
      sha256 "4669475ca0ac09c08495f2e0552da8c85582bb820883fb344275c54a4f2fb0a1"
    end
  end

  def install
    if OS.mac?
      # macOS remembers privacy choices by the bundle's identifier, and by
      # path for the bare program, whose path changes with each version.
      # The bare one stays beside it for Takt to copy to other places.
      libexec.install "takt.app", "takt"
      bin.install_symlink libexec/"takt.app/Contents/MacOS/takt"
    else
      bin.install "takt"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/takt version")
  end
end
