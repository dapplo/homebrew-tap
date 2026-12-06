cask "stripwolf" do
  version "v1.0.91"

  on_intel do
    sha256 "6c96c914ac1e4aa1147d1ca4b0c8f2e039bc1c181d496ca169447e0732ebe8f7"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-x64-v1.0.91-g42121f7.tar.gz"
  end
  on_arm do
    sha256 "650a1417c1ff317544225e3c8434cbd418011326ea1f4b52a2e26e010ae90bd2"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-arm64-v1.0.91-g42121f7.tar.gz"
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
