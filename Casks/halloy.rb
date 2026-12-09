cask "halloy" do
  version "2026.10.1"

  url "https://github.com/squidowl/halloy/releases/download/2026.10.1/halloy.dmg"
  name "halloy"
  desc "IRC application written in Rust"
  homepage "https://github.com/squidowl/halloy"
  sha256 "ed68eff66295ae1fa950eca112a5c4221b632154e501a4960c7cf4cfa4e8e093"

  auto_updates true

  app "halloy.app"

  zap trash: [
    "~/Library/Application Support/halloy",
  ]
end
