cask "frostline" do
  arch arm: "arm64", intel: "x64"

  version "0.1.2"
  sha256 arm:   "c0d57999ef051893a83e6b4f7fbd630efa277e75615758131931c52be731db65",
         intel: "982300fb20810340a75102a9f9dfa4e0ed1e869936b70edd1861bee351197c4c"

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
