cask "pos-arm" do
  version "v1.11.1"

  url "https://github.com/Posnic/POS/releases/download/v1.11.1/Posnic-1.11.1-macos-arm64.dmg"
  name "POS-arm"
  desc "Open source, offline-first POS and billing software for retail and restaurant workflows"
  homepage "https://www.posnic.com/"
  sha256 "f018acc80ba4993d7891ecf341adf284320a77c3f7f51021ac6cce6232eb6999"

  auto_updates true

  app "Posnic.app"

  zap trash: [
    "~/Library/Application Support/pos-arm",
  ]
end
