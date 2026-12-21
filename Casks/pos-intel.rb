cask "pos-intel" do
  version "v1.10.0"

  url "https://github.com/Posnic/POS/releases/download/v1.10.0/Posnic-1.10.0-macos-x64.dmg"
  name "POS-intel"
  desc "Open source, offline-first POS and billing software for retail and restaurant workflows"
  homepage "https://www.posnic.com/"
  sha256 "36ad64dedbe135780c8072b7cbc20c0e37f9d71714328644fcf1c9e11b135fa7"

  auto_updates true

  app "Posnic.app"

  zap trash: [
    "~/Library/Application Support/pos-intel",
  ]
end
