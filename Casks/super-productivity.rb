cask "super-productivity" do
  version "v20.3.2"

  url "https://github.com/super-productivity/super-productivity/releases/download/v20.3.2/superProductivity-universal.dmg"
  name "super-productivity"
  desc "Super Productivity is an advanced todo list app with integrated Timeboxing and time tracking capabilities. It also comes with integrations for Jira, Gitlab, GitHub and Open Project."
  homepage "https://github.com/johannesjo/super-productivity"
  sha256 "3968fc56eeb1618568e4d838fdb0e7ec37ab329e955ddd713b1f2e774586416a"

  auto_updates true

  app "super-productivity.app"

  zap trash: [
    "~/Library/Application Support/super-productivity",
  ]
end
