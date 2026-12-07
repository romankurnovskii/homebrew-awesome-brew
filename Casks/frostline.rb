cask "frostline" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "b42a4b54736cd8cd9c5225fc6ee342425ed0b804a2fa055c6d121bcd48a49568",
         intel: "ed5d828328d4c239f301fd21077f2bd98e7f4b203e6e0ea0e33f22c49e73a01c"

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
