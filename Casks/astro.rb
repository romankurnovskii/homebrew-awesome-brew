cask "astro" do
  version "342"

  url "https://github.com/matteospada/astro/releases/download/342/Astro.dmg"
  name "astro"
  desc "Astro - App Store Optimization tool for iOS Developers | tryastro.app"
  homepage "https://github.com/matteospada/astro"
  sha256 "b10dd4a92ca0a94a3ccb4aaf583813e3361ec435dfebd80b1c4d70f2b0cf620d"

  auto_updates true

  app "astro.app"

  zap trash: [
    "~/Library/Application Support/astro",
  ]
end
