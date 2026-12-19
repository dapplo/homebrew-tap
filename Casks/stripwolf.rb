cask "stripwolf" do
  version "v1.0.133"

  on_intel do
    sha256 "9e47d0dd48e6cdcbce680acba8dda1152047f928c548131c42a0eaa0c9c974b2"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-x64-v1.0.133-g596a0e7.tar.gz"
  end
  on_arm do
    sha256 "2dc0fe6ef176dfaaa111b50f0439e98935abc3833bd890a3bfd00d5f2c91bd6d"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-arm64-v1.0.133-g596a0e7.tar.gz"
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
