cask "stripwolf" do
  version "v1.0.104"

  on_intel do
    sha256 "44940a6d1f64f77bd35ce71da675676f9ac144880ea9ee2072b823c77b4a7efd"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-x64-v1.0.104-gdf99d65.tar.gz"
  end
  on_arm do
    sha256 "6efb1fe2bcc7215125cae9db7dd39cc4fc4f307a91832d8c6e85cde1e669be19"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-arm64-v1.0.104-gdf99d65.tar.gz"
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
