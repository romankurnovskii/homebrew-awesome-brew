cask "fader" do
  version "0.28.0"
  sha256 "814dc76d40449dca9bd62194544798d05ea460fb2ed4e6a2e7a1ef5cc93bc1ce"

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
