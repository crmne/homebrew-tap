cask "zapfast" do
  version "0.22.1"
  sha256 "760eff6638fa54d75816d9eabc30744cbfc7fbd977a6b1891bb560c033d71d67"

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
