cask "app-monorepo-intel" do
  version "v6.8.0"

  url "https://github.com/OneKeyHQ/app-monorepo/releases/download/v6.8.0/OneKey-Wallet-6.8.0-mac-x64.dmg"
  name "app-monorepo-intel"
  desc "Open source and community driven crypto wallet"
  homepage "https://github.com/OneKeyHQ/app-monorepo"
  sha256 "4d1239ccc2049d7df52dfe39338e57936afaa2394f8ea64282c6da9af0bf0827"

  auto_updates true

  app "app-monorepo-intel.app"

  zap trash: [
    "~/Library/Application Support/app-monorepo-intel",
  ]
end
