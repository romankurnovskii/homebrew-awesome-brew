cask "super-productivity" do
  version "v20.4.0"

  url "https://github.com/super-productivity/super-productivity/releases/download/v20.4.0/superProductivity-universal.dmg"
  name "super-productivity"
  desc "Super Productivity is an advanced todo list app with integrated Timeboxing and time tracking capabilities. It also comes with integrations for Jira, Gitlab, GitHub and Open Project."
  homepage "https://github.com/johannesjo/super-productivity"
  sha256 "e71ef79938180fc047d5b96f956100c6d8298286762e49dc69cd6a4ab153e021"

  auto_updates true

  app "super-productivity.app"

  zap trash: [
    "~/Library/Application Support/super-productivity",
  ]
end
