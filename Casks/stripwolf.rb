cask "stripwolf" do
  version "v1.0.131"

  on_intel do
    sha256 "bffae913f1ec1f71843a02812cd699853dde329498c3bd5d3ee3e3ba58c2f00e"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-x64-v1.0.131-g04ba195.tar.gz"
  end
  on_arm do
    sha256 "725e553c9aaa92f0367ef58950b2409755e47f68648a1a4930455b50b4a19c79"
    url "https://github.com/dapplo/StripWolf/releases/download/#{version}/StripWolf-macOS-arm64-v1.0.131-g04ba195.tar.gz"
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
