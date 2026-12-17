cask "stenografista" do
  version "1.29.0"
  sha256 "0bf08bfcbcc3d8df8f3934d57beba615944466ed72650eb2739ccbf36b065ea3"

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
