cask "justhireme" do
  version "v1.7.2"

  url "https://github.com/vasu-devs/JustHireMe/releases/download/v1.7.2/JustHireMe_1.7.2_aarch64.dmg"
  name "JustHireMe"
  desc "JustHireMe - Local-first AI job intelligence workbench for scraping roles, ranking fit, and generating tailored application materials."
  homepage "https://github.com/vasu-devs/JustHireMe"
  sha256 "62d6b07d22c0ae42fa9444b96a2c34c098de384eaa8edfdfc16e27afb4f242ad"

  auto_updates true

  app "JustHireMe.app"

  zap trash: [
    "~/Library/Application Support/justhireme",
  ]
end
