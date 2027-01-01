cask "snapapp-resize" do
  version "1.0.2"
  sha256 "7d317ca825785960abb1d5ba7365f61366edd88f5b3d4caceb8f6ea381379f65"

  url "https://github.com/founden-bot/snapapp/releases/download/resize-v#{version}/SnapApp-Resize-#{version}.dmg",
      verified: "github.com/founden-bot/snapapp/"
  name "SnapApp Resize"
  desc "Resize, convert and watermark many pictures at once"
  homepage "https://snapapp.im/resize-images-mac"

  depends_on macos: ">= :sonoma"

  app "SnapApp Resize.app"

  zap trash: [
    "~/Library/Application Scripts/im.snapapp.resize",
    "~/Library/Containers/im.snapapp.resize",
  ]
end
