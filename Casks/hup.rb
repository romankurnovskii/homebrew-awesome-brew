cask "hup" do
  arch arm: "arm64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "5d44aa467911957ef677897bad0b8a7e0111f8bfc78b0fbdf88bd735a50a72e9",
         intel: "11be43c1746ec0eed2ad4b9975e74ce940f5695064ccc2d5b3125f0c5149180b"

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
