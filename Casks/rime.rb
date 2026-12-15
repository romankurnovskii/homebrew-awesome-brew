cask "rime" do
  version "1.1.1"
  sha256 "15e52899b7c5f564d64a0c1a88680be3b0629d0fd56363219e1cce47f1bc1edc"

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
