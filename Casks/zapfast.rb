cask "zapfast" do
  version "0.23.0"
  sha256 "38e1859978379b2fe06f790f7e6b221ba78c8257175901bd422b0936424cdfed"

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
