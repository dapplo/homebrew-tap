cask "stripwolf" do
  version "v1.0.87"

  on_intel do
    sha256 "fda3407ce03135916d209ba381c4d1e69eddcbf61d325f5967303efeb1140723"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-x64-v1.0.87-g75000e1.tar.gz"
  end
  on_arm do
    sha256 "b9ad317599616c99f7bfe4590463445463e08b43d54e90957226abbe85390b42"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-arm64-v1.0.87-g75000e1.tar.gz"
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
