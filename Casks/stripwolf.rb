cask "stripwolf" do
  version "v1.0.138"

  on_intel do
    sha256 "ac0768eac9a36a9358abe422186090aaa11faf84dc4a0d328cd61c98efa39c27"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-x64-v1.0.138-gf7f6df6.tar.gz"
  end
  on_arm do
    sha256 "da958480a61c2ff3e0cf0cd2e324ccacbcee2ea0f87cfa8f6f69c5609d9346c9"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-arm64-v1.0.138-gf7f6df6.tar.gz"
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
