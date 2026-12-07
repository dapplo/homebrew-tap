cask "stripwolf" do
  version "v1.0.94"

  on_intel do
    sha256 "765b8a6474d2ca8a69372b2b48bc4ae92f9033bb02c60a1158e963486e8a2930"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-x64-v1.0.94-g8815102.tar.gz"
  end
  on_arm do
    sha256 "9356805cbbf9ed3b6fd274f0089b8437064e09527cfb232fff0c6815e01e9f82"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-arm64-v1.0.94-g8815102.tar.gz"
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
