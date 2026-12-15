cask "rime" do
  version "1.1.2"
  sha256 "edc939b7a9dc52a58a0269888b0d8f7856fdb2bac5255bc3812cdaca8f2267af"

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
