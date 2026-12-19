cask "astro" do
  version "343"

  url "https://github.com/matteospada/astro/releases/download/343/Astro.dmg"
  name "astro"
  desc "Astro - App Store Optimization tool for iOS Developers | tryastro.app"
  homepage "https://github.com/matteospada/astro"
  sha256 "717cd43dc42bd1ba90848aa386f1236a8f5607422b5ac308ae2f30f42b9b5eee"

  auto_updates true

  app "astro.app"

  zap trash: [
    "~/Library/Application Support/astro",
  ]
end
