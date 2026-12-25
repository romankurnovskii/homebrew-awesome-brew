cask "drawio-desktop" do
  version "v33.0.9"

  url "https://github.com/jgraph/drawio-desktop/releases/download/v33.0.9/draw.io-universal-33.0.9.dmg"
  name "drawio-desktop"
  desc "Official electron build of draw.io"
  homepage "https://github.com/jgraph/drawio-desktop"
  sha256 "d237c37b027efe2102d8a7100f8d8004bffd8c150c3e9d08cd87564e43affc70"

  auto_updates true

  app "drawio-desktop.app"

  zap trash: [
    "~/Library/Application Support/drawio-desktop",
  ]
end
