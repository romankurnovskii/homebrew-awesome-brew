cask "needle" do
  version "1.0.1"
  sha256 "20139f4055bab71cba57ad2717a55497116e27b71ceb4ebb445fbfc5d14045f6"

  url "https://github.com/Yvsleyen00941/Needle/releases/download/v#{version}/Needle-macOS-v#{version}.zip"
  name "Needle"
  desc "Now-playing cover in the empty corner beside the Dock"
  homepage "https://yorben.me/needle/"

  depends_on macos: :tahoe

  app "Needle.app"

  zap trash: [
    "~/Library/Caches/com.yorben.needle",
    "~/Library/Preferences/com.yorben.needle.plist",
  ]
end
