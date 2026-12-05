cask "picgo-intel" do
  version "v3.0.5"

  url "https://github.com/Molunerfinn/PicGo/releases/download/v3.0.5/PicGo-3.0.5-x64.dmg"
  name "PicGo-intel"
  desc "A simple & beautiful tool for pictures uploading built by vue-cli-electron-builder"
  homepage "https://github.com/Molunerfinn/PicGo"
  sha256 "8d25999fa88e73c750800d2e2926b16e45e5f4a07e39e55b3996518b8dfc981d"

  auto_updates true

  app "PicGo-intel.app"

  zap trash: [
    "~/Library/Application Support/picgo-intel",
  ]
end
