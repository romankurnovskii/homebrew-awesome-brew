cask "snapapp-resize" do
  version "1.0.1"
  sha256 "2227d15eb6f381fb90476b786f39e34c4c4dac9d99e4acd438f8883e88982ebb"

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
