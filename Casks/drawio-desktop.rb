cask "drawio-desktop" do
  version "v33.0.6"

  url "https://github.com/jgraph/drawio-desktop/releases/download/v33.0.6/draw.io-universal-33.0.6.dmg"
  name "drawio-desktop"
  desc "Official electron build of draw.io"
  homepage "https://github.com/jgraph/drawio-desktop"
  sha256 "84aaa02fa43ffa48edef5b27c729116041c0adb4ff78bb5da3257944fd298803"

  auto_updates true

  app "drawio-desktop.app"

  zap trash: [
    "~/Library/Application Support/drawio-desktop",
  ]
end
