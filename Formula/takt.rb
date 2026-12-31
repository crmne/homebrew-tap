class Takt < Formula
  desc "Agent-native job scheduler for your software factory"
  homepage "https://takt.now"
  version "0.5.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.5.0/takt_0.5.0_darwin_arm64.tar.gz"
      sha256 "9bbb57cd0b44b2a2add89660c4027daa98dd0810e0b8b111df210fefa33f8aab"
    else
      url "https://github.com/crmne/takt/releases/download/v0.5.0/takt_0.5.0_darwin_amd64.tar.gz"
      sha256 "e65de101fc48e0d2633198f66bfdcebd9de557d0c36575183549bdc0c73a0d89"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.5.0/takt_0.5.0_linux_arm64.tar.gz"
      sha256 "b0b8d5616a9885012653a9e261a532f05c86250333814790186c202d55a5fa4d"
    else
      url "https://github.com/crmne/takt/releases/download/v0.5.0/takt_0.5.0_linux_amd64.tar.gz"
      sha256 "0c757d15799b4e4ce5670207db93fc6506ed0580dac3bee34d51fee54fcef949"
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
