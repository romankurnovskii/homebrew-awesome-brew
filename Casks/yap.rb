cask "yap" do
  version "0.7.90"
  sha256 "a38cca95a7eda9dc7611cb71afc0aa0c36bed535f23dc92addd61e1632d58523"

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
