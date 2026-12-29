cask "astro" do
  version "344"

  url "https://github.com/matteospada/astro/releases/download/344/Astro.dmg"
  name "astro"
  desc "Astro - App Store Optimization tool for iOS Developers | tryastro.app"
  homepage "https://github.com/matteospada/astro"
  sha256 "2b5ba625c5c592f2553d4658fbc83041d238af0e4153529e4f9c34421795c76a"

  auto_updates true

  app "astro.app"

  zap trash: [
    "~/Library/Application Support/astro",
  ]
end
