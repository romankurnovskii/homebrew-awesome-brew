cask "picgo-arm" do
  version "v3.1.0"

  url "https://github.com/Molunerfinn/PicGo/releases/download/v3.1.0/PicGo-3.1.0-arm64.dmg"
  name "PicGo-arm"
  desc "A simple & beautiful tool for pictures uploading built by vue-cli-electron-builder"
  homepage "https://github.com/Molunerfinn/PicGo"
  sha256 "982de0552ea16f06393803240785eee34ba95a6549a2edcb44faedf6deeb9a95"

  auto_updates true

  app "PicGo-arm.app"

  zap trash: [
    "~/Library/Application Support/picgo-arm",
  ]
end
