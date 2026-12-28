cask "snapapp-translate" do
  version "1.0.1"
  sha256 "349858dc01affa2edacaef9f291d3f94c17f55a1f8923431fb2333c4b59f1353"

  url "https://github.com/founden-bot/snapapp/releases/download/translate-v#{version}/SnapApp-Translate-#{version}.dmg",
      verified: "github.com/founden-bot/snapapp/"
  name "SnapApp Translate"
  desc "Translate anything on the screen"
  homepage "https://snapapp.im/translate-screen-mac"

  depends_on macos: ">= :sequoia"

  app "SnapApp Translate.app"

  zap trash: [
    "~/Library/Application Scripts/im.snapapp.translate",
    "~/Library/Containers/im.snapapp.translate",
  ]
end
