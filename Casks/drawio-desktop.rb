cask "drawio-desktop" do
  version "v32.8.8"

  url "https://github.com/jgraph/drawio-desktop/releases/download/v32.8.8/draw.io-universal-32.8.8.dmg"
  name "drawio-desktop"
  desc "Official electron build of draw.io"
  homepage "https://github.com/jgraph/drawio-desktop"
  sha256 "42f7a97de6e1c2f1619e09a08fb00782958861b6645e9a6a81a47c60e4695538"

  auto_updates true

  app "drawio-desktop.app"

  zap trash: [
    "~/Library/Application Support/drawio-desktop",
  ]
end
