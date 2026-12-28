cask "stenografista" do
  version "1.34.0"
  sha256 "0896d08fdfbfdad7c3118561cfea78c75ead72cbf08a3d7bc0200ac9480b3d97"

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
