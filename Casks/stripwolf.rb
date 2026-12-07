cask "stripwolf" do
  version "v1.0.96"

  on_intel do
    sha256 "32c4fc3d2a635b89d121879c54a9cfb8614f925898c027f49ac9a0faf0c3d07d"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-x64-v1.0.96-gd0630b6.tar.gz"
  end
  on_arm do
    sha256 "17a438e6479f71150b15289bace87c3b544d08b5d1c38499bcec4d07441a8f61"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-arm64-v1.0.96-gd0630b6.tar.gz"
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
