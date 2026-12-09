cask "hup" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "42e7c6203162117431674c95c075d6a2011ddaeb3f399471597aa1b206acbc6f",
         intel: "b174caf9f6d03efe9cbd42ddf9c1ed2206e9a1fc1d872f5c92741f5319522196"

  url "https://github.com/Yvsleyen00941/Hup/releases/download/v#{version}/Hup-macOS-#{arch}-v#{version}.dmg"
  name "Hup"
  desc "Study buddy who catches you doomscrolling and smashes the tab shut"
  homepage "https://yorben.me/hup/"

  depends_on macos: :monterey

  app "Hup.app"

  zap trash: [
    "~/Library/Application Support/Hup",
    "~/Library/Caches/com.yorben.Hup",
    "~/Library/Logs/Hup",
    "~/Library/Preferences/com.yorben.Hup.plist",
  ]
end
