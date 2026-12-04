cask "openresearch-cli" do
  version "v0.2.32"

  url "https://github.com/alphaXiv/OpenResearch/releases/download/v0.2.32/OpenResearch.dmg"
  name "openresearch-cli"
  desc "Run parallel research agents with any model"
  homepage "https://github.com/alphaXiv/openresearch-cli"
  sha256 "b934aacd7fdf6d78eea8be65f9fec78c1d1ec601f3f9f58d14d80a3dd6f1288b"

  auto_updates true

  app "openresearch-cli.app"

  zap trash: [
    "~/Library/Application Support/openresearch-cli",
  ]
end
