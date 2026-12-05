cask "picgo-arm" do
  version "v3.0.5"

  url "https://github.com/Molunerfinn/PicGo/releases/download/v3.0.5/PicGo-3.0.5-arm64.dmg"
  name "PicGo-arm"
  desc "A simple & beautiful tool for pictures uploading built by vue-cli-electron-builder"
  homepage "https://github.com/Molunerfinn/PicGo"
  sha256 "a98a87a9fb2a6d52c981ab9c70e0dedf87d711289d2fa040676231e13b2bdf6e"

  auto_updates true

  app "PicGo-arm.app"

  zap trash: [
    "~/Library/Application Support/picgo-arm",
  ]
end
