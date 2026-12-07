cask "veil" do
  version "0.1.0"
  sha256 "7ed508ea2b288842c216fcfdd79dd2e577409a5d734d9bb077366d243a30be64"

  url "https://github.com/Yvsleyen00941/Veil/releases/download/v#{version}/Veil-macOS-v#{version}.zip"
  name "Veil"
  desc "Focus app that frosts over the screen except one or two apps"
  homepage "https://yorben.me/veil/"

  depends_on macos: :tahoe

  app "Veil.app"

  zap trash: "~/Library/Preferences/com.yorben.Veil.plist"
end
