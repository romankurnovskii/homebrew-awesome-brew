cask "super-productivity" do
  version "v20.2.0"

  url "https://github.com/super-productivity/super-productivity/releases/download/v20.2.0/superProductivity-universal.dmg"
  name "super-productivity"
  desc "Super Productivity is an advanced todo list app with integrated Timeboxing and time tracking capabilities. It also comes with integrations for Jira, Gitlab, GitHub and Open Project."
  homepage "https://github.com/johannesjo/super-productivity"
  sha256 "8d7a5280a06db1fbb1539b628635b49500616841620b92473bfb215100333db9"

  auto_updates true

  app "super-productivity.app"

  zap trash: [
    "~/Library/Application Support/super-productivity",
  ]
end
