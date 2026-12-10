cask "astro" do
  version "341"

  url "https://github.com/matteospada/astro/releases/download/341/Astro.dmg"
  name "astro"
  desc "Astro - App Store Optimization tool for iOS Developers | tryastro.app"
  homepage "https://github.com/matteospada/astro"
  sha256 "9b6e7e083272b3feb57ea3032fcb50f2c99fe3d5f9e6a3a8934204ce18b3a95a"

  auto_updates true

  app "astro.app"

  zap trash: [
    "~/Library/Application Support/astro",
  ]
end
