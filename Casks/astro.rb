cask "astro" do
  version "340"

  url "https://github.com/matteospada/astro/releases/download/340/Astro.dmg"
  name "astro"
  desc "Astro - App Store Optimization tool for iOS Developers | tryastro.app"
  homepage "https://github.com/matteospada/astro"
  sha256 "5debe19087809c47b986f2e9550b7852a3a99898135254f503f7ca1765a40b06"

  auto_updates true

  app "astro.app"

  zap trash: [
    "~/Library/Application Support/astro",
  ]
end
