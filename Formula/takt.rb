class Takt < Formula
  desc "Agent-native job scheduler for your software factory"
  homepage "https://takt.now"
  version "0.4.3"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.4.3/takt_0.4.3_darwin_arm64.tar.gz"
      sha256 "57045c667b68e88fecc9d1c1ad64bcacb3884df0c3ca1487ff376f5628136418"
    else
      url "https://github.com/crmne/takt/releases/download/v0.4.3/takt_0.4.3_darwin_amd64.tar.gz"
      sha256 "5f1d35af4a2503d234b75484ee14fe0d72cdd7f2c21045ac69cbb9629f7a421d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/crmne/takt/releases/download/v0.4.3/takt_0.4.3_linux_arm64.tar.gz"
      sha256 "0a4b69ec531ffb626e727a08cb4147ce579029b0cd284d5e39ab44895be94225"
    else
      url "https://github.com/crmne/takt/releases/download/v0.4.3/takt_0.4.3_linux_amd64.tar.gz"
      sha256 "4f6fd665ac2f3bf399b3e3d3e79a4dd264b12b578dbb6eaef5ced6488bcc4c27"
    end
  end

  def install
    bin.install "takt"
  end

  test do
    assert_match "takt:", shell_output("#{bin}/takt --help")
  end
end
