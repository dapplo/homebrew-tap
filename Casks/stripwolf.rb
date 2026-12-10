cask "stripwolf" do
  version "v1.0.97"

  on_intel do
    sha256 "3ecfa5103488b0c74f9e1018a9f42cc5222de39de65fc9584aeff2e49c5c937d"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-x64-v1.0.97-g43d547a.tar.gz"
  end
  on_arm do
    sha256 "6de019f8369329cd959a1d53893801241b7a41894bd988dd47dbc3d88506b4be"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-arm64-v1.0.97-g43d547a.tar.gz"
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
