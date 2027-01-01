cask "snapapp-draw" do
  version "1.0.2"
  sha256 "7fbd67ed9116ebf6839ca8b5b14f3734ae6aa2143859fd313a4680da0fe7618a"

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
