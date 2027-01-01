cask "snapapp-paint" do
  version "1.0.2"
  sha256 "1c1ec2cd268fbe351ecfee77d5590e72b3e0795ff63c6860ce10c6ef5e47de67"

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
