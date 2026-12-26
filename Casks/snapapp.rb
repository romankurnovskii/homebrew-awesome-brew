cask "snapapp" do
  version "0.3.46"
  sha256 "7ec74a4d5c5922dc93af4b803aa1d58f75ba2ba0f9046b8527eedec8a5e8b9ce"

  url "https://github.com/founden-bot/snapapp/releases/download/v#{version}/snapapp-#{version}-mac.zip",
      verified: "github.com/founden-bot/snapapp/"
  name "SnapApp"
  desc "Native Mac snipping tool for screenshots, arrows, blur, redaction, and OCR"
  homepage "https://snapapp.im/"

  livecheck do
    url "https://github.com/founden-bot/snapapp"
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "SnapApp.app"

  caveats <<~EOS
    SnapApp runs 100% locally on macOS 14+ (Apple Silicon & Intel) with zero cloud uploads.
    Core capture and markup (arrows, shapes, pen, text, highlights) are free with no account.

    Switching from Windows Snipping Tool?
      - 5-minute New Mac setup guide: https://snapapp.im/new-mac-setup-from-windows
      - Windows 11 Snipping Tool vs macOS Shift+Cmd+5 matrix: https://snapapp.im/windows-snipping-tool-vs-mac-screenshot

    Developer integrations & Pro Lifetime:
      - PR & bug-report redaction workflow: https://snapapp.im/pr-bug-screenshots
      - CLI wrapper: brew install founden-bot/tap/snapapp-cli
      - URL scheme:  open "snapapp://capture"
      - Solo Lifetime ($9.99 once w/ SNAPAPPYE26 through Dec 31, reg. $19.99): https://snapapp.im/pricing#buy
      - Team Packs ($149 for 5 Macs / $299 Unlimited): https://snapapp.im/teams
  EOS

  zap trash: [
    "~/Library/Application Support/SnapApp",
    "~/Library/Caches/im.snapapp.mac",
    "~/Library/Preferences/im.snapapp.mac.plist",
  ]
end
