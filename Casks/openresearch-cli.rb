cask "openresearch-cli" do
  version "v0.3.0"

  url "https://github.com/alphaXiv/OpenResearch/releases/download/v0.3.0/OpenResearch.dmg"
  name "openresearch-cli"
  desc "Run parallel research agents with any model"
  homepage "https://github.com/alphaXiv/openresearch-cli"
  sha256 "053c220a01b86ad0aa4c761d0d54c53a48588b7e9b59bc77aac5a47cffb28403"

  auto_updates true

  app "openresearch-cli.app"

  zap trash: [
    "~/Library/Application Support/openresearch-cli",
  ]
end
