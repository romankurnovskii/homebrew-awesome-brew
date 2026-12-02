cask "app-monorepo-arm" do
  version "v6.8.0"

  url "https://github.com/OneKeyHQ/app-monorepo/releases/download/v6.8.0/OneKey-Wallet-6.8.0-mac-arm64.dmg"
  name "app-monorepo-arm"
  desc "Open source and community driven crypto wallet"
  homepage "https://github.com/OneKeyHQ/app-monorepo"
  sha256 "9eac893792831a3ca80b0b393cd7d586bd0e7b66559e8becc844f8046a774ad1"

  auto_updates true

  app "app-monorepo-arm.app"

  zap trash: [
    "~/Library/Application Support/app-monorepo-arm",
  ]
end
