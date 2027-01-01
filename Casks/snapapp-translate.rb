cask "snapapp-translate" do
  version "1.0.2"
  sha256 "4b7cb49d9f414c5a40cbbcc076cb3b2cc6c0f7868d40b3e085178ea13c889153"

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
