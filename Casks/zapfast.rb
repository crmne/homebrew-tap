cask "zapfast" do
  version "0.22.2"
  sha256 "bfa8401d46996f92211e3ccfa9f149a0ace6c1ee4f4bd1d7283c9716fe3256b3"

  url "https://github.com/crmne/zapfast/releases/download/v#{version}/zapfast-v#{version}-macos-universal.dmg"
  name "ZapFast"
  desc "Native WhatsApp client"
  homepage "https://zapfast.rocks"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "ZapFast.app"
end
