cask "snapapp" do
  version "0.3.39"
  sha256 "3f5f55e5483b8b917323898f3c29162bd8903f2d9322fc1a910c4eb86d43d9da"

  url "https://github.com/founden-bot/snapapp/releases/download/v#{version}/snapapp-#{version}-mac.zip"
  name "SnapApp"
  desc "Native Mac snipping tool for screenshots, arrows, blur, redaction, and OCR"
  homepage "https://snapapp.im/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "SnapApp.app"

  caveats <<~EOS
    SnapApp runs 100% locally on macOS 14+ (Apple Silicon & Intel) with zero cloud uploads.
    Core capture and markup (arrows, shapes, pen, text, highlights) are free with no account.

    Developer integrations:
      - CLI wrapper: brew install founden-bot/tap/snapapp-cli
      - URL scheme:  open "snapapp://capture"
      - Raycast, Alfred, PopClip, Hammerspoon & MDM kits: https://github.com/founden-bot/snapapp
      - Solo Lifetime ($19.99 once) & Team Packs ($149 for 5 Macs / $299 Unlimited): https://snapapp.im/teams
  EOS

  zap trash: [
    "~/Library/Application Support/SnapApp",
    "~/Library/Caches/im.snapapp.mac",
    "~/Library/Preferences/im.snapapp.mac.plist",
  ]
end
