cask "stripwolf" do
  version "v1.0.128"

  on_intel do
    sha256 "8784aacdb5fe8e33d91b56086d302051f99529554ad85a8dd5f1a4a5de9503d9"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-x64-v1.0.128-gdeb78fb.tar.gz"
  end
  on_arm do
    sha256 "8abc9013dbd7365de9f3c9695e26cc6050c67ff3e854de562ec002ab11a2a49c"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-arm64-v1.0.128-gdeb78fb.tar.gz"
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
