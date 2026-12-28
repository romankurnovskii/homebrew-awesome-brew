cask "snapapp-paint" do
  version "1.0.1"
  sha256 "77bf92f5902790aba78e1e33102fec6bb60efbdf69a19427252181557e2cfe49"

  url "https://github.com/founden-bot/snapapp/releases/download/paint-v#{version}/SnapApp-Paint-#{version}.dmg",
      verified: "github.com/founden-bot/snapapp/"
  name "SnapApp Paint"
  desc "Simple paint program"
  homepage "https://snapapp.im/paint-for-mac"

  depends_on macos: ">= :sonoma"

  app "SnapApp Paint.app"

  zap trash: [
    "~/Library/Application Scripts/im.snapapp.paint",
    "~/Library/Containers/im.snapapp.paint",
  ]
end
