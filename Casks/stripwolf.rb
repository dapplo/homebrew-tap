cask "stripwolf" do
  version "v1.0.90"

  on_intel do
    sha256 "1328ef05f3047157ad9e22c9c24d9f18eb11aa006ea29c25155072945342cd7a"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-x64-v1.0.90-ga969184.tar.gz"
  end
  on_arm do
    sha256 "0eaf238dd5bcd2a397e832c63b7d3d94c88410f9de1c286ff32199e05a48b146"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-arm64-v1.0.90-ga969184.tar.gz"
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
