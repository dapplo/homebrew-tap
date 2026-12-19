cask "stripwolf" do
  version "v1.0.137"

  on_intel do
    sha256 "30bd100806c5092bca23d2001bc07c4015e40fbfe6ac4266666f2a824ebe4618"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-x64-v1.0.137-gc729d3b.tar.gz"
  end
  on_arm do
    sha256 "2370e1d1d7d502643fc20254bafe53c52bb1b15a99a19d0091c8bf9f138690dd"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-arm64-v1.0.137-gc729d3b.tar.gz"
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
