cask "pos-intel" do
  version "v1.11.1"

  url "https://github.com/Posnic/POS/releases/download/v1.11.1/Posnic-1.11.1-macos-x64.dmg"
  name "POS-intel"
  desc "Open source, offline-first POS and billing software for retail and restaurant workflows"
  homepage "https://www.posnic.com/"
  sha256 "23b1a8155df8c253067816bb0d8435e8858c06e34c248ea3a66f7b7e42f4963a"

  auto_updates true

  app "Posnic.app"

  zap trash: [
    "~/Library/Application Support/pos-intel",
  ]
end
