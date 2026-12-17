cask "veil" do
  version "0.1.1"
  sha256 "be3e6644bb784a559a5db8d21f3d2294a338dc630c853367d17126e97b1e424c"

  url "https://github.com/Yvsleyen00941/Veil/releases/download/v#{version}/Veil-macOS-v#{version}.zip"
  name "Veil"
  desc "Focus app that frosts over the screen except one or two apps"
  homepage "https://yorben.me/veil/"

  depends_on macos: :tahoe

  app "Veil.app"

  zap trash: "~/Library/Preferences/com.yorben.Veil.plist"
end
