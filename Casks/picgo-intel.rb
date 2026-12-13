cask "picgo-intel" do
  version "v3.1.0"

  url "https://github.com/Molunerfinn/PicGo/releases/download/v3.1.0/PicGo-3.1.0-x64.dmg"
  name "PicGo-intel"
  desc "A simple & beautiful tool for pictures uploading built by vue-cli-electron-builder"
  homepage "https://github.com/Molunerfinn/PicGo"
  sha256 "75a9a6340151fd3374732c63ed36e6bf200364edd6df766b9acfa092ff1ab762"

  auto_updates true

  app "PicGo-intel.app"

  zap trash: [
    "~/Library/Application Support/picgo-intel",
  ]
end
