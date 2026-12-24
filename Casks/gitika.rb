cask "gitika" do
  version "0.1.0"
  sha256 "ec7fc7ff112c21a1853b72c5c26d0ceb37edfb1662717ec6e7e7d775002719b2"

  url "https://github.com/pantafive/gitika/releases/download/v#{version}/Gitika-#{version}.dmg"
  name "Gitika"
  desc "GitHub and GitLab notifications that wake coding agents and show what needs you"
  homepage "https://gitika.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Gitika.app"

  uninstall quit: "app.gitika"

  zap trash: [
    "~/.config/gitika",
    "~/Library/Application Support/gitika",
    "~/Library/Caches/app.gitika",
    "~/Library/HTTPStorages/app.gitika",
    "~/Library/Preferences/app.gitika.plist",
    "~/Library/WebKit/app.gitika",
  ]

  caveats <<~EOS
    Gitika requires macOS 13.3 or later.

    Claude Code and Codex call Gitika from their hooks. Before uninstalling, open
    Settings → AI agents in Gitika and press Disconnect for each connected agent.
  EOS
end
