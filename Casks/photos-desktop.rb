cask "photos-desktop" do
  version "v2.0.0"

  url "https://github.com/ente/photos-desktop/releases/download/v2.0.0/ente-2.0.0-universal.dmg"
  name "photos-desktop"
  desc "Desktop app for ente Photos"
  homepage "https://github.com/ente-io/photos-desktop"
  sha256 "8a7c1953abcabd0089501ec0d844cc2fd8cfdf5fca5f4fcaa3b84fae72c127a7"

  auto_updates true

  app "photos-desktop.app"

  zap trash: [
    "~/Library/Application Support/photos-desktop",
  ]
end
