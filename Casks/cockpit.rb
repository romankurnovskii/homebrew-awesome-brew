cask "cockpit" do
  version "1.1.0"
  sha256 "bd10d9f40e54c601037cf167d38af1bfffe140512dc06066b94f7264a3fc369e"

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
