cask "snapapp-draw" do
  version "1.0.1"
  sha256 "cc0ece799fb4d6556f7cbb305437694bff721580dec4fe4d8a872b842693f173"

  url "https://github.com/founden-bot/snapapp/releases/download/draw-v#{version}/SnapApp-Draw-#{version}.dmg",
      verified: "github.com/founden-bot/snapapp/"
  name "SnapApp Draw"
  desc "Draw on the live screen while presenting"
  homepage "https://snapapp.im/draw-on-screen-mac"

  depends_on macos: ">= :sonoma"

  app "SnapApp Draw.app"

  zap trash: [
    "~/Library/Application Scripts/im.snapapp.draw",
    "~/Library/Containers/im.snapapp.draw",
  ]
end
