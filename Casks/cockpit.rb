cask "cockpit" do
  version "1.1.1"
  sha256 "e94e93867821b914ea98831cd6d41ff892421eeeba8a3ed15e6d21f4d84f1ec9"

  url "https://github.com/Yvsleyen00941/Cockpit/releases/download/v#{version}/Cockpit-macOS-v#{version}.zip"
  name "Cockpit"
  desc "Daily dashboard with calendar, Notion tasks, mail, music and portfolio"
  homepage "https://yorben.me/cockpit/"

  depends_on macos: :tahoe

  app "Cockpit.app"

  zap trash: [
    "~/Library/Application Support/Cockpit",
    "~/Library/Logs/Cockpit",
    "~/Library/Preferences/com.yorben.Cockpit.plist",
  ]
end
