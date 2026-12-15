cask "yap" do
  version "0.7.89"
  sha256 "5bead9cd74ddb47e6b910684ee32190cdbaaf6d768c32f593c32a889b4904290"

  url "https://yapapp.cc/downloads/Yap-#{version}-mac-arm64.zip"
  name "Yap"
  desc "Private on-device voice dictation: hold a key, speak, and the text appears"
  homepage "https://yapapp.cc/mac"

  livecheck do
    url "https://yapapp.cc/api/desktop/download"
    regex(/Yap[._-]v?(\d+(?:\.\d+)+)[._-]mac[._-]arm64\.zip/i)
    strategy :header_match
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Yap.app"

  zap trash: [
    "~/Library/Application Support/Yap",
    "~/Library/Caches/co.founden.verba.desktop",
    "~/Library/Caches/co.founden.verba.desktop.ShipIt",
    "~/Library/Preferences/co.founden.verba.desktop.plist",
  ]
end
