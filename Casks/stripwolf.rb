cask "stripwolf" do
  version "v1.0.95"

  on_intel do
    sha256 "8357d865c67cfdd8740ace6a4ea6dd16596338cd25799c4c3750b51730612238"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-x64-v1.0.95-g79e5f98.tar.gz"
  end
  on_arm do
    sha256 "2aac82ccc654d74d7b3c96036c63e9da4fff32456cfcb5fb24f8df0c602b6782"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-arm64-v1.0.95-g79e5f98.tar.gz"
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
