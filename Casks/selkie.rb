cask "selkie" do
  version "0.1.0"
  sha256 "27570937c0d3f9addf640d68b3616b365360df6cd5ff47ec5787bf008487fdef"

  url "https://github.com/Yvsleyen00941/Selkie/releases/download/v#{version}/Selkie-macOS-v#{version}.zip"
  name "Selkie"
  desc "Turns the edges of the trackpad into volume and brightness sliders"
  homepage "https://yorben.me/selkie/"

  depends_on macos: :tahoe

  app "Selkie.app"

  zap trash: "~/Library/Preferences/com.yorben.Selkie.plist"
end
