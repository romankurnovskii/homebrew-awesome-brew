cask "tape" do
  version "1.0.1"
  sha256 "743f566a4699479390c6e53dc6d048270c0860a0b630223a93f1ebf07e4aff0d"

  url "https://github.com/Yvsleyen00941/Tape/releases/download/v#{version}/Tape-macOS-v#{version}.zip"
  name "Tape"
  desc "Stock ticker in the empty corner beside the Dock"
  homepage "https://yorben.me/tape/"

  depends_on macos: :tahoe

  app "Tape.app"

  zap trash: [
    "~/Library/Application Support/Tape",
    "~/Library/Caches/com.yorben.tape",
    "~/Library/Preferences/com.yorben.tape.plist",
  ]
end
