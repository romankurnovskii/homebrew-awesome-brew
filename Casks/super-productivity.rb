cask "super-productivity" do
  version "v21.0.0"

  url "https://github.com/super-productivity/super-productivity/releases/download/v21.0.0/superProductivity-universal.dmg"
  name "super-productivity"
  desc "Super Productivity is an advanced todo list app with integrated Timeboxing and time tracking capabilities. It also comes with integrations for Jira, Gitlab, GitHub and Open Project."
  homepage "https://github.com/johannesjo/super-productivity"
  sha256 "ff70408b54896de3b97145eb25a0bf10a1d24bdedbb540d9188acc8cd3393465"

  auto_updates true

  app "super-productivity.app"

  zap trash: [
    "~/Library/Application Support/super-productivity",
  ]
end
