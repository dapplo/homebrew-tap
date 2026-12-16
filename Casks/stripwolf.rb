cask "stripwolf" do
  version "v1.0.120"

  on_intel do
    sha256 "e3097f2c6b79e42a5effe2c3331c7d4f358dc26342bc11941b67c2cee8d2488a"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-x64-v1.0.120-gfe139fd.tar.gz"
  end
  on_arm do
    sha256 "1ae82e9fbab6e2b7e5a8170c8f21116d84ffd10e23177e4caa4b9bd865cb2267"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-arm64-v1.0.120-gfe139fd.tar.gz"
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
