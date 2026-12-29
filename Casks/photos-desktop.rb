cask "photos-desktop" do
  version "v2.0.1"

  url "https://github.com/ente/photos-desktop/releases/download/v2.0.1/ente-2.0.1-universal.dmg"
  name "photos-desktop"
  desc "Desktop app for ente Photos"
  homepage "https://github.com/ente-io/photos-desktop"
  sha256 "ff4ab355b8af84ce2fe386769a280607a079c0e6e50ea3f7492c8a7370e87c2c"

  auto_updates true

  app "photos-desktop.app"

  zap trash: [
    "~/Library/Application Support/photos-desktop",
  ]
end
