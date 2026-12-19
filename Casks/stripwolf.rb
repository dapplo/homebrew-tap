cask "stripwolf" do
  version "v1.0.132"

  on_intel do
    sha256 "976e11fce666fd668c7d57b15b579679dcdb3607dde267b0507af312f3c550ed"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-x64-v1.0.132-g0146f49.tar.gz"
  end
  on_arm do
    sha256 "01682054cb7298b70f8ce276ca267e904ed596e60b5b3d007f23f9d8a8bd4311"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-arm64-v1.0.132-g0146f49.tar.gz"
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
