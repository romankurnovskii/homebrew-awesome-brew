cask "photos-desktop" do
  version "v2.0.0"

  url "https://github.com/ente/photos-desktop/releases/download/v2.0.0/ente-2.0.0-universal.dmg"
  name "photos-desktop"
  desc "Desktop app for ente Photos"
  homepage "https://github.com/ente-io/photos-desktop"
  sha256 "c361095a9a15f677f3f48a264b5fed897080c8970522cca1af98d88a2ac1420c"

  auto_updates true

  app "photos-desktop.app"

  zap trash: [
    "~/Library/Application Support/photos-desktop",
  ]
end
