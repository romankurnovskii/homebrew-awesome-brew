cask "rime" do
  version "1.1.0"
  sha256 "0ca31fb225ee82d04ae056bf2fef676c928af90bbe63bb0622147a8e238e0e7a"

  url "https://github.com/Yvsleyen00941/Rime/releases/download/v#{version}/Rime-macOS-v#{version}.zip"
  name "Rime"
  desc "Distraction-free macOS PDF reader with frosted-ice focus backdrop"
  homepage "https://yorben.me/rime/"

  depends_on macos: :golden_gate

  app "Rime.app"

  zap trash: [
    "~/Library/Preferences/com.yorben.Rime.plist",
    "~/Library/Saved Application State/com.yorben.Rime.savedState",
  ]
end
