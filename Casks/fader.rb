cask "fader" do
  version "0.29.0"
  sha256 "d7ad32cfdae6042791795e41a85317aa4bc8e2b047723df7a6107c1b350237be"

  url "https://github.com/pantafive/fader/releases/download/v#{version}/Fader-#{version}.dmg"
  name "Fader"
  desc "Per-app volume and one-click audio output switching in the menu bar"
  homepage "https://fader.pantafive.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Fader.app"

  uninstall quit: "dev.pantafive.fader"

  zap trash: "~/Library/Preferences/dev.pantafive.fader.plist"
end
