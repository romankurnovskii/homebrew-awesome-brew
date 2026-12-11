cask "frostline" do
  arch arm: "arm64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "d517fe0c69d92442e3ee5eeb91dfad1cc3a51c36a6e83ee41ec4cdc3bf8ebc6d",
         intel: "91239d6e7a08b840e1cc47122d04d71371b752ba251834a20243b6df9ed62889"

  url "https://github.com/Yvsleyen00941/Frostline/releases/download/v#{version}/Frostline-macOS-#{arch}-v#{version}.dmg"
  name "Frostline"
  desc "Snow that piles up on your windows, cleared by a little red plow"
  homepage "https://yorben.me/frostline/"

  depends_on macos: :monterey

  app "Frostline.app"

  zap trash: [
    "~/Library/Application Support/Frostline",
    "~/Library/Caches/com.yorben.Frostline",
    "~/Library/Logs/Frostline",
    "~/Library/Preferences/com.yorben.Frostline.plist",
  ]
end
