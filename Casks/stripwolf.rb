cask "stripwolf" do
  version "v1.0.124"

  on_intel do
    sha256 "5ad748f0afd998c88ddfbd97d6d9b90495030ff84b5536aad20b2b839128cbcb"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-x64-v1.0.124-gbe93714.tar.gz"
  end
  on_arm do
    sha256 "6edcc12e7a3e6847d8783bd0764f475f90198d705c22656e65a46239cb6d1ea4"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-arm64-v1.0.124-gbe93714.tar.gz"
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
