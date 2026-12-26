cask "stenografista" do
  version "1.33.4"
  sha256 "1dad0d4a62f9aa39ca695385ef1c0998bdefca7d82af25e356f0ea327c9ef1cf"

  url "https://github.com/pantafive/stenografista/releases/download/v#{version}/Stenografista.dmg",
      verified: "github.com/pantafive/stenografista/"
  name "Stenografista"
  desc "Local recording and transcription for meetings and audio files"
  homepage "https://stenografista.com/"

  livecheck do
    url "https://dl.stenografista.com/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Stenografista.app"
end
