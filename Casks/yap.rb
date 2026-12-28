cask "yap" do
  version "0.7.95"
  sha256 "88c910e3bb2af6a45c2a375d1db35966057831514d8ad9f9385689bc5af1c8e5"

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
