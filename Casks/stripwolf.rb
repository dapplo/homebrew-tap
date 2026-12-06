cask "stripwolf" do
  version "v1.0.92"

  on_intel do
    sha256 "157a2247c8dd78ea00ff2db5587905abc2c8ef7afb11702ef697b220d29bf093"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-x64-v1.0.92-g7542bcf.tar.gz"
  end
  on_arm do
    sha256 "4edc796fe7d14182863630918c4bffedce69b5389b6cf2bf70b3f755caec08f4"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-arm64-v1.0.92-g7542bcf.tar.gz"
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
