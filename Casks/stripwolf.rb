cask "stripwolf" do
  version "v1.0.122"

  on_intel do
    sha256 "22e73036eb9a22ea7a058fbab731a196caaa9b36e89626731844fa92c26fccac"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-x64-v1.0.122-g7ff88bc.tar.gz"
  end
  on_arm do
    sha256 "095694fa366bd7ea566622679ed45bfdd6b41d5adf0a5de631a2019b0f012d31"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-arm64-v1.0.122-g7ff88bc.tar.gz"
  end

  name "StripWolf"
  desc "Cross-platform comic book reader with Komga integration"
  homepage "https://github.com/dapplo/StripWolf"

  app "StripWolf.app"

  zap trash: [
    "~/Library/Application Support/StripWolf",
    "~/Library/Preferences/net.dapplo.stripwolf.plist",
    "~/Library/Saved Application State/net.dapplo.stripwolf.savedState",
  ]
end
