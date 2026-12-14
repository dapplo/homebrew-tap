cask "stripwolf" do
  version "v1.0.116"

  on_intel do
    sha256 "3421d2e8123e1106b8cf804c147e32539fac8b7acb48f9e62e54ed3fb9f3a063"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-x64-v1.0.116-gdedc951.tar.gz"
  end
  on_arm do
    sha256 "13b138d35ef668224beb6797b1b44cc5e2ced6469725d7545d4739d87cd9dbb2"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-arm64-v1.0.116-gdedc951.tar.gz"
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
