cask "stripwolf" do
  version "v1.0.105"

  on_intel do
    sha256 "7a09ce116f574a59f9cfea8d1345f7ae83757db214785d9cbda0f0617c20aa8b"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-x64-v1.0.105-g7133013.tar.gz"
  end
  on_arm do
    sha256 "e35fbf8e08015a761a163d73377b884c34b953c55b56db14c3eeb3318e42749e"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-arm64-v1.0.105-g7133013.tar.gz"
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
