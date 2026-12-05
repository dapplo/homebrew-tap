cask "stripwolf" do
  version "v1.0.85"

  on_intel do
    sha256 "9f633b18156568805808b4efc8ade55f4ced2f7c42199c01b8bd36a6183312e1"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-x64-v1.0.85-g43f7ef7.tar.gz"
  end
  on_arm do
    sha256 "5fc7f7742c78c9f54d895a2de4af5633d686b178142a3575115dc5cad185a91f"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-arm64-v1.0.85-g43f7ef7.tar.gz"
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
