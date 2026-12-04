cask "drawio-desktop" do
  version "v32.8.0"

  url "https://github.com/jgraph/drawio-desktop/releases/download/v32.8.0/draw.io-universal-32.8.0.dmg"
  name "drawio-desktop"
  desc "Official electron build of draw.io"
  homepage "https://github.com/jgraph/drawio-desktop"
  sha256 "d946eaad93ab51250d02a53e8fc521c700e974977166f7fe7184b94afc40fb18"

  auto_updates true

  app "drawio-desktop.app"

  zap trash: [
    "~/Library/Application Support/drawio-desktop",
  ]
end
