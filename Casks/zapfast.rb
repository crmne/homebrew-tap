cask "zapfast" do
  version "0.22.0"
  sha256 "1bc3f2904a2d17b2d08fc4d1d1485c4bc93fa80ea1f53b885082caf87b649913"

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
