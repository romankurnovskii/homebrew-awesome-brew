cask "pos-arm" do
  version "v1.10.0"

  url "https://github.com/Posnic/POS/releases/download/v1.10.0/Posnic-1.10.0-macos-arm64.dmg"
  name "POS-arm"
  desc "Open source, offline-first POS and billing software for retail and restaurant workflows"
  homepage "https://www.posnic.com/"
  sha256 "0f9af0110e2b9c767fa35fdf3b77b36756ba25f52e8abe426ae6f4530d0e4eb2"

  auto_updates true

  app "Posnic.app"

  zap trash: [
    "~/Library/Application Support/pos-arm",
  ]
end
